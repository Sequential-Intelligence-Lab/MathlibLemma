import argparse
import json
import os
from collections import Counter
from concurrent.futures import ThreadPoolExecutor, as_completed
from dataclasses import asdict, dataclass
from pathlib import Path
from typing import Any
from uuid import uuid4

import httpx
from openai import OpenAI

from components.lean_utils import extract_lean_code_after_marker


CURRENT_DIR = Path(__file__).resolve().parent
PROJECT_ROOT = CURRENT_DIR.parent
PROVE_MARKER = "### Complete Lean 4 Proof"


@dataclass
class AttemptRecord:
    trial: int
    prompt: str
    response: str
    candidate: str
    messages: list[dict[str, Any]]
    runtime_error: str | None


class OpenAILLM:
    def __init__(
        self,
        model: str,
        max_completion_tokens: int,
        base_url: str | None = None,
        reasoning_effort: str | None = None,
    ) -> None:
        api_key = os.environ.get("OPENAI_API_KEY")
        if not api_key:
            raise ValueError("Missing OPENAI_API_KEY")
        self.client = OpenAI(api_key=api_key, base_url=base_url)
        self.model = model
        self.max_completion_tokens = max_completion_tokens
        self.reasoning_effort = reasoning_effort

    def generate(self, prompt: str) -> str:
        request: dict[str, Any] = {
            "model": self.model,
            "messages": [{"role": "user", "content": prompt}],
            "max_completion_tokens": self.max_completion_tokens,
        }
        if self.reasoning_effort:
            request["reasoning_effort"] = self.reasoning_effort
        response = self.client.chat.completions.create(**request)
        content = response.choices[0].message.content or ""
        if isinstance(content, str):
            return content.strip()
        parts: list[str] = []
        for item in content:
            text = getattr(item, "text", None)
            if text:
                parts.append(text)
        return "\n".join(parts).strip()


class DirectKiminaClient:
    def __init__(self, api_url: str, http_timeout: int = 600) -> None:
        self.api_url = api_url.rstrip("/")
        self.http_timeout = http_timeout

    def check(self, code: str, timeout: int) -> dict[str, Any]:
        payload = {
            "snippets": [{"id": uuid4().hex, "code": code}],
            "timeout": timeout,
            "debug": False,
            "reuse": False,
        }
        with httpx.Client(
            timeout=httpx.Timeout(self.http_timeout, read=self.http_timeout)
        ) as client:
            response = client.post(f"{self.api_url}/api/check", json=payload)
            response.raise_for_status()
            return response.json()


def collect_messages(raw_response: dict[str, Any]) -> tuple[list[dict[str, Any]], str | None]:
    try:
        result = (raw_response.get("results") or [])[0]
        response = result.get("response") or {}
        messages = response.get("messages") or []
        runtime_error = str(result.get("error")) if result.get("error") else None
    except Exception:
        return [], "Malformed Kimina response"
    return [message for message in messages if isinstance(message, dict)], runtime_error


def has_error(messages: list[dict[str, Any]], runtime_error: str | None) -> bool:
    return bool(runtime_error) or any(msg.get("severity") == "error" for msg in messages)


def build_proof_prompt(lemma_statement: str, history: str) -> str:
    return (
        f"{lemma_statement}\n Complete the proof in Lean. Below is your previous failed trials and corresponding "
        f"errors. \n {history} \n You are using Lean 4. Make sure you use correct API and make sure the solution "
        "you generate can compile. You can assume every related file is already imported so do not add any new import. "
        "But the namespace may not be opened properly. Before producing the Lean 4 code to formally prove the given "
        "theorem, provide a detailed proof plan outlining the main proof steps and strategies. The plan should "
        "highlight key ideas, intermediate lemmas, and proof structures that will guide the construction of the final "
        f"formal proof. At the end of your response, start a newline with '{PROVE_MARKER}' and then write down the "
        "error-free lean code with complete proof. Write the complete lemma with proof including everything you see "
        "at the beginning of this message. Do not just write the proof."
    )


def select_shard_files(files: list[Path], num_shards: int, shard_index: int) -> list[Path]:
    if num_shards <= 0:
        raise ValueError("--num-shards must be positive")
    if not 0 <= shard_index < num_shards:
        raise ValueError("--shard-index must satisfy 0 <= shard-index < num-shards")
    if num_shards == 1:
        return files
    return [file for idx, file in enumerate(files) if idx % num_shards == shard_index]


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description="Prove selected Batch4 topic groups.")
    parser.add_argument(
        "--input-dir",
        default=(PROJECT_ROOT / "mathlib4-lemma/Batch4/MathlibLemmaCompilableCompleteConditions").as_posix(),
    )
    parser.add_argument(
        "--output-dir",
        default=(PROJECT_ROOT / "mathlib4-lemma/Batch4/MathlibLemmaProvedGPT51").as_posix(),
    )
    parser.add_argument("--topics", required=True, help="Comma-separated topic list without .lean suffix.")
    parser.add_argument("--model", default=os.environ.get("OPENAI_MODEL", "gpt-5.1"))
    parser.add_argument("--base-url", default=os.environ.get("OPENAI_BASE_URL"))
    parser.add_argument("--reasoning-effort", default=os.environ.get("OPENAI_REASONING_EFFORT"))
    parser.add_argument("--max-completion-tokens", type=int, default=50000)
    parser.add_argument("--kimina-url", default=os.environ.get("KIMINA_URL", "http://localhost:8004"))
    parser.add_argument("--max-trials", type=int, default=3)
    parser.add_argument("--timeout", type=int, default=6000)
    parser.add_argument("--workers", type=int, default=1)
    parser.add_argument("--num-shards", type=int, default=1)
    parser.add_argument("--shard-index", type=int, default=0)
    parser.add_argument("--overwrite", action="store_true")
    return parser.parse_args()


def main() -> None:
    args = parse_args()
    input_dir = Path(args.input_dir).resolve()
    output_dir = Path(args.output_dir).resolve()
    topics = [topic.strip() for topic in args.topics.split(",") if topic.strip()]
    if not topics:
        raise ValueError("No topics provided")

    input_files: list[Path] = []
    for topic in topics:
        input_files.extend(sorted((input_dir / topic).rglob("*.lean")))
    if not input_files:
        raise ValueError(f"No compilable .lean files found for topics {topics}")
    input_files = sorted(dict.fromkeys(input_files))
    input_files = select_shard_files(input_files, args.num_shards, args.shard_index)
    output_dir.mkdir(parents=True, exist_ok=True)

    llm = OpenAILLM(
        model=args.model,
        max_completion_tokens=args.max_completion_tokens,
        base_url=args.base_url,
        reasoning_effort=args.reasoning_effort,
    )
    kimina = DirectKiminaClient(api_url=args.kimina_url)

    def prove_one(input_file: Path) -> tuple[str, str]:
        rel = input_file.relative_to(input_dir)
        output_lean = output_dir / rel
        output_json = output_lean.with_suffix(".json")
        if output_json.exists() and not args.overwrite:
            return rel.as_posix(), "skipped_existing"

        lemma_statement = input_file.read_text(encoding="utf-8")
        history = ""
        attempts: list[AttemptRecord] = []
        last_prompt = None

        for trial in range(1, args.max_trials + 1):
            last_prompt = build_proof_prompt(lemma_statement, history)
            response = llm.generate(last_prompt)
            candidate = extract_lean_code_after_marker(response, PROVE_MARKER).strip()
            if not candidate:
                attempts.append(
                    AttemptRecord(
                        trial=trial,
                        prompt=last_prompt,
                        response=response,
                        candidate="",
                        messages=[],
                        runtime_error="Missing Lean code after proof marker",
                    )
                )
                continue

            raw = kimina.check(candidate, args.timeout)
            messages, runtime_error = collect_messages(raw)
            attempts.append(
                AttemptRecord(
                    trial=trial,
                    prompt=last_prompt,
                    response=response,
                    candidate=candidate,
                    messages=messages,
                    runtime_error=runtime_error,
                )
            )
            if not has_error(messages, runtime_error):
                output_lean.parent.mkdir(parents=True, exist_ok=True)
                output_lean.write_text(candidate, encoding="utf-8")
                output_json.write_text(
                    json.dumps(
                        {
                            "status": "success",
                            "num_trials": trial,
                            "input_file": input_file.as_posix(),
                            "output_file": output_lean.as_posix(),
                            "prompt": last_prompt,
                            "lemma_proof": candidate,
                            "attempts": [asdict(a) for a in attempts],
                        },
                        ensure_ascii=False,
                        indent=2,
                    ),
                    encoding="utf-8",
                )
                return rel.as_posix(), "success"
            history = f"{history}\n {candidate} \n {runtime_error or str(messages)} \n"

        output_json.parent.mkdir(parents=True, exist_ok=True)
        output_json.write_text(
            json.dumps(
                {
                    "status": "timeout",
                    "num_trials": -2,
                    "input_file": input_file.as_posix(),
                    "output_file": output_lean.as_posix(),
                    "prompt": last_prompt,
                    "attempts": [asdict(a) for a in attempts],
                },
                ensure_ascii=False,
                indent=2,
            ),
            encoding="utf-8",
        )
        return rel.as_posix(), "timeout"

    counts: Counter[str] = Counter()
    processed: list[dict[str, str]] = []

    print(f"Topics: {topics}", flush=True)
    print(f"Kimina: {args.kimina_url}", flush=True)
    print(
        f"Shard: {args.shard_index}/{args.num_shards} ({len(input_files)} files in this shard)",
        flush=True,
    )

    if args.workers == 1:
        for index, input_file in enumerate(input_files, start=1):
            rel, status = prove_one(input_file)
            counts[status] += 1
            processed.append({"file": rel, "status": status})
            print(f"[{index}/{len(input_files)}] {status}: {rel}", flush=True)
    else:
        with ThreadPoolExecutor(max_workers=args.workers) as executor:
            futures = {executor.submit(prove_one, p): p for p in input_files}
            for index, future in enumerate(as_completed(futures), start=1):
                rel, status = future.result()
                counts[status] += 1
                processed.append({"file": rel, "status": status})
                print(f"[{index}/{len(input_files)}] {status}: {rel}", flush=True)

    summary_path = output_dir / (
        "_summary_group_"
        + "__".join(topic.replace("/", "__") for topic in topics)
        + f"_shard_{args.shard_index}_of_{args.num_shards}.json"
    )
    summary_path.write_text(
        json.dumps(
            {
                "topics": topics,
                "kimina_url": args.kimina_url,
                "num_shards": args.num_shards,
                "shard_index": args.shard_index,
                "counts": dict(counts),
                "processed": processed,
            },
            ensure_ascii=False,
            indent=2,
        ),
        encoding="utf-8",
    )
    print(f"Finished. Summary written to {summary_path}", flush=True)


if __name__ == "__main__":
    main()
