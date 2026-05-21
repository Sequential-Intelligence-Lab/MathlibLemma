import argparse
import json
import os
import random
import re
import sys
from dataclasses import asdict, dataclass
from datetime import datetime
from pathlib import Path

from openai import OpenAI

CURRENT_DIR = Path(__file__).resolve().parent
REPO_ROOT = CURRENT_DIR.parents[3]
KIMINA_CLIENT_DIR = REPO_ROOT / "kimina-lean-server" / "client"
if str(KIMINA_CLIENT_DIR) not in sys.path:
    sys.path.insert(0, str(KIMINA_CLIENT_DIR))

from kimina_client import KiminaClient


@dataclass
class AttemptRecord:
    trial: int
    ok: bool
    error_messages: list[str]
    prompt: str
    response: str
    lean_code: str
    runtime_error: str | None


def extract_lean_code(text: str) -> str:
    fenced = re.findall(r"```[^\n]*\n(.*?)```", text, flags=re.DOTALL)
    if fenced:
        return fenced[-1].strip()
    return text.strip()


def extract_final_lean(text: str) -> str:
    marker = "error-free code"
    idx = text.lower().rfind(marker)
    if idx == -1:
        return extract_lean_code(text)
    return extract_lean_code(text[idx + len(marker) :])


def collect_error_messages(result) -> list[str]:
    response = getattr(result, "response", None) or {}
    messages = response.get("messages") or []
    return [m.get("data", "") for m in messages if m.get("severity") == "error" and m.get("data")]


def has_errors(result) -> bool:
    response = getattr(result, "response", None)
    if not response:
        return True
    messages = response.get("messages") or []
    return any(message.get("severity") == "error" for message in messages)


class LLMClient:
    def __init__(self) -> None:
        api_key = os.environ.get("LLM_API_KEY") or os.environ.get("OPENAI_API_KEY")
        if not api_key:
            raise ValueError("Missing LLM_API_KEY / OPENAI_API_KEY")
        base_url = os.environ.get("LLM_BASE_URL") or "https://api.openai.com/v1"
        self.model = os.environ.get("LLM_MODEL", "gpt-5.1")
        self.max_tokens = int(os.environ.get("LLM_MAX_TOKENS", "50000"))
        self.temperature = float(os.environ.get("LLM_TEMPERATURE", "1"))
        self.top_p = float(os.environ.get("LLM_TOP_P", "1"))
        self.client = OpenAI(api_key=api_key, base_url=base_url)

    def generate(self, prompt: str) -> str:
        resp = self.client.chat.completions.create(
            model=self.model,
            messages=[{"role": "user", "content": prompt}],
            max_completion_tokens=self.max_tokens,
            temperature=self.temperature,
            top_p=self.top_p,
        )
        return (resp.choices[0].message.content or "").strip()


def build_prompt_from_previous(previous_prompt: str | None, lean_text: str, mode: str) -> str:
    base = (previous_prompt or "").strip()
    if not base:
        base = (
            "Fix the following Lean 4 theorem statement so it compiles.\n"
            "Never prove the theorem; keep `sorry`.\n"
            "Return Lean code only.\n\n"
            f"{lean_text}\n"
        )
    if mode == "explicit_conditions":
        extra = (
            "\n\nNow regenerate a compilable theorem statement with this additional requirement:\n"
            "1) Explicitly list all necessary conditions and assumptions before generating the formal statement.\n"
            "2) Then write a newline containing exactly `error-free code` and provide the final Lean code.\n"
            "3) Keep `sorry`; do not attempt a proof.\n"
            "4) Do not add imports.\n"
        )
        return base + extra
    return base


def build_retry_prompt(current_prompt: str, error_messages: list[str]) -> str:
    return (
        current_prompt
        + "\nCompiler errors from your previous output:\n"
        + json.dumps(error_messages, ensure_ascii=False)
        + "\n\nTry again with the same output format (`error-free code` marker + Lean code).\n"
    )


def run_one_file(
    llm: LLMClient,
    lean_client: KiminaClient,
    lean_file: Path,
    json_file: Path,
    max_trials: int,
    timeout: int,
    mode: str,
) -> tuple[bool, int, list[AttemptRecord], str]:
    meta = json.loads(json_file.read_text(encoding="utf-8"))
    previous_prompt = meta.get("prompt") or ""
    lean_text = lean_file.read_text(encoding="utf-8")
    prompt = build_prompt_from_previous(previous_prompt, lean_text, mode)
    attempts: list[AttemptRecord] = []
    final_code = lean_text

    for trial in range(1, max_trials + 1):
        try:
            response_text = llm.generate(prompt)
            lean_code = extract_final_lean(response_text)
            final_code = lean_code

            check_result = lean_client.check(
                [lean_code], timeout=timeout, batch_size=1, max_workers=1, show_progress=False
            )
            result = check_result.results[0]
            errors = collect_error_messages(result)
            ok = (not result.error) and (not has_errors(result))

            attempts.append(
                AttemptRecord(
                    trial=trial,
                    ok=ok,
                    error_messages=errors,
                    prompt=prompt,
                    response=response_text,
                    lean_code=lean_code,
                    runtime_error=None,
                )
            )
            if ok:
                return True, trial, attempts, final_code
            prompt = build_retry_prompt(prompt, errors)
        except Exception as exc:
            attempts.append(
                AttemptRecord(
                    trial=trial,
                    ok=False,
                    error_messages=[],
                    prompt=prompt,
                    response="",
                    lean_code="",
                    runtime_error=str(exc),
                )
            )
    return False, -1, attempts, final_code


def is_previously_proved(proved_json: Path) -> bool:
    if not proved_json.exists():
        return False
    try:
        data = json.loads(proved_json.read_text(encoding="utf-8"))
    except Exception:
        return False
    return int(data.get("num_trials", -1)) >= 0


def main() -> None:
    parser = argparse.ArgumentParser(description="Formalizer repair-loop experiment with per-attempt records.")
    parser.add_argument(
        "--compilable-dir",
        default=str(REPO_ROOT / "mathlib4-lemma" / "Batch1" / "MathlibLemmaCompilable"),
    )
    parser.add_argument(
        "--proved-dir",
        default=str(REPO_ROOT / "mathlib4-lemma" / "Batch1" / "MathlibLemmaProvedGPT"),
    )
    parser.add_argument("--seeds", nargs="+", type=int, default=[0, 1])
    parser.add_argument("--sample-size", type=int, default=30)
    parser.add_argument("--max-trials", type=int, default=10)
    parser.add_argument("--timeout", type=int, default=60)
    parser.add_argument(
        "--mode",
        choices=["explicit_conditions", "original_prompt"],
        default="explicit_conditions",
    )
    parser.add_argument(
        "--output-root",
        default=str(REPO_ROOT / "experiments" / "statement_conditions_reuse_gpt51_v3"),
    )
    args = parser.parse_args()

    compilable_dir = Path(args.compilable_dir)
    proved_dir = Path(args.proved_dir)

    lean_files = sorted(compilable_dir.rglob("*.lean"))
    pairs: list[tuple[Path, Path]] = []
    for lean_file in lean_files:
        json_file = lean_file.with_suffix(".json")
        if json_file.exists():
            pairs.append((lean_file, json_file))
    if not pairs:
        raise ValueError(f"No .lean/.json pairs found under {compilable_dir}")

    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    run_root = Path(args.output_root) / f"run_{timestamp}"
    run_root.mkdir(parents=True, exist_ok=False)

    manifest = {
        "compilable_dir": str(compilable_dir),
        "proved_dir": str(proved_dir),
        "seeds": args.seeds,
        "sample_size": args.sample_size,
        "max_trials": args.max_trials,
        "timeout": args.timeout,
        "mode": args.mode,
        "run_root": str(run_root),
        "note": "No overwrite: each run uses a timestamped output folder.",
    }
    (run_root / "manifest.json").write_text(json.dumps(manifest, indent=2, ensure_ascii=False), encoding="utf-8")

    llm = LLMClient()
    lean_client = KiminaClient(api_url=os.environ.get("KIMINA_URL", "http://127.0.0.1:8003"))
    global_summary = {"seeds": [], "run_root": str(run_root)}

    for seed in args.seeds:
        rng = random.Random(seed)
        selected = rng.sample(pairs, k=min(args.sample_size, len(pairs)))
        seed_dir = run_root / f"seed_{seed}"
        seed_dir.mkdir(parents=True, exist_ok=True)

        summary = {
            "seed": seed,
            "sample_size": len(selected),
            "new_compilable_passed": 0,
            "previously_proved": 0,
            "both_new_compilable_and_previously_proved": 0,
            "results": [],
        }

        print(f"\n=== Seed {seed} ===")
        for lean_file, json_file in selected:
            rel = lean_file.relative_to(compilable_dir)
            print(f"Running: {rel}")
            ok, num_trials, attempts, final_code = run_one_file(
                llm=llm,
                lean_client=lean_client,
                lean_file=lean_file,
                json_file=json_file,
                max_trials=args.max_trials,
                timeout=args.timeout,
                mode=args.mode,
            )

            output_lean = seed_dir / rel
            output_lean.parent.mkdir(parents=True, exist_ok=True)
            output_lean.write_text(final_code, encoding="utf-8")

            output_json = output_lean.with_suffix(".json")
            output_json.write_text(
                json.dumps(
                    {
                        "source_lean": str(lean_file),
                        "source_json": str(json_file),
                        "ok": ok,
                        "num_trials": num_trials,
                        "attempts": [asdict(a) for a in attempts],
                    },
                    indent=2,
                    ensure_ascii=False,
                ),
                encoding="utf-8",
            )

            proved_json = (proved_dir / rel).with_suffix(".json")
            prev_proved = is_previously_proved(proved_json)
            if ok:
                summary["new_compilable_passed"] += 1
            if prev_proved:
                summary["previously_proved"] += 1
            if ok and prev_proved:
                summary["both_new_compilable_and_previously_proved"] += 1

            summary["results"].append(
                {
                    "file": str(rel),
                    "new_compilable_ok": ok,
                    "new_num_trials": num_trials,
                    "previously_proved": prev_proved,
                    "output_lean": str(output_lean),
                    "output_json": str(output_json),
                }
            )

        summary_path = seed_dir / "summary.json"
        summary_path.write_text(json.dumps(summary, indent=2, ensure_ascii=False), encoding="utf-8")
        print(
            f"Seed {seed}: new compilable {summary['new_compilable_passed']}/{summary['sample_size']}, "
            f"previously proved {summary['previously_proved']}/{summary['sample_size']}"
        )
        print(f"Saved: {summary_path}")
        global_summary["seeds"].append(summary)

    (run_root / "global_summary.json").write_text(
        json.dumps(global_summary, indent=2, ensure_ascii=False), encoding="utf-8"
    )
    print(f"\nRun complete. Outputs saved under: {run_root}")


if __name__ == "__main__":
    main()
