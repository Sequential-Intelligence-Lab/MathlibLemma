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
MARKER = "error-free code"


@dataclass
class AttemptRecord:
    trial: int
    prompt: str
    response: str
    candidate_statement: str
    compiler_messages: list[dict[str, Any]]
    duplicate_declaration: bool
    runtime_error: str | None


@dataclass
class FileResult:
    status: str
    num_trials: int
    input_file: str
    output_file: str
    prompt: str | None
    compilable_statement: str | None
    attempts: list[AttemptRecord]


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


def collect_compiler_messages(check_result: dict[str, Any]) -> tuple[list[dict[str, Any]], str | None]:
    try:
        result = (check_result.get("results") or [])[0]
        response = result.get("response") or {}
        messages = response.get("messages") or []
        runtime_error = str(result.get("error")) if result.get("error") else None
    except Exception:
        return [], "Failed to parse Lean check response."
    return [message for message in messages if isinstance(message, dict)], runtime_error


def has_error(messages: list[dict[str, Any]], runtime_error: str | None) -> bool:
    return bool(runtime_error) or any(message.get("severity") == "error" for message in messages)


def has_duplicate_declaration(messages: list[dict[str, Any]]) -> bool:
    return any("has already been declared" in str(message) for message in messages)


ORIGINAL_PROMPT_SUFFIX = (
    "Try your best to fix the errors. You are using Lean 4. "
    "Do not overthink. Try to add missing stuff first in the errors. "
    "Never try to prove the lemma. There is no need to prove it. Just put a sorry. "
    "Focus on making the lemma statement compilable. "
    "Do not make any assumption on the environment variables. "
    "Make sure the lemma statement is self-contained. "
    "You can assume every related file is already imported so do not add any new import. "
    "But the namesapce may not be opened properly. "
)


COMPLETE_CONDITIONS_PROMPT_SUFFIX = (
    ORIGINAL_PROMPT_SUFFIX
    + "Do not wrap the result in a namespace, section, or other extra commands. "
    + "After any import lines, return exactly one lemma/theorem command only. "
    + "If the original lemma name is invalid or already declared, rename the lemma itself to a fresh unqualified name instead of adding a namespace wrapper. "
    + "Make sure all necessary conditions, hypotheses, typeclass assumptions, side conditions, "
    + "and variable binders are explicitly included. "
)


def build_fix_prompt(history: str, prompt_variant: str) -> str:
    if prompt_variant == "original":
        suffix = ORIGINAL_PROMPT_SUFFIX
    elif prompt_variant == "complete_conditions":
        suffix = COMPLETE_CONDITIONS_PROMPT_SUFFIX
    else:
        raise ValueError(f"Unknown prompt_variant: {prompt_variant}")
    return (
        f"{history} {suffix}At the end of your response, start a newline with '{MARKER}' "
        "and then write down the error-free lean code."
    )


def select_shard_files(input_files: list[Path], num_shards: int, shard_index: int) -> list[Path]:
    if num_shards <= 0:
        raise ValueError("--num-shards must be positive")
    if not 0 <= shard_index < num_shards:
        raise ValueError("--shard-index must satisfy 0 <= shard-index < num-shards")
    if num_shards == 1:
        return input_files
    return [input_file for idx, input_file in enumerate(input_files) if idx % num_shards == shard_index]


def stringify_feedback(messages: list[dict[str, Any]], runtime_error: str | None) -> str:
    if runtime_error and messages:
        return f"{messages}\nLean runtime error: {runtime_error}"
    if runtime_error:
        return runtime_error
    return str(messages)


def fix_lemma(
    lemma_statement: str,
    llm: OpenAILLM,
    lean_client: DirectKiminaClient,
    max_trials: int,
    timeout: int,
    prompt_variant: str,
    input_file: Path,
    output_file: Path,
) -> FileResult:
    attempts: list[AttemptRecord] = []

    initial_raw = lean_client.check(lemma_statement, timeout=timeout)
    initial_messages, initial_runtime_error = collect_compiler_messages(initial_raw)
    if has_duplicate_declaration(initial_messages):
        return FileResult(
            status="duplicate_declaration",
            num_trials=-1,
            input_file=input_file.as_posix(),
            output_file=output_file.as_posix(),
            prompt=None,
            compilable_statement=None,
            attempts=[],
        )
    if not has_error(initial_messages, initial_runtime_error):
        return FileResult(
            status="already_compilable",
            num_trials=0,
            input_file=input_file.as_posix(),
            output_file=output_file.as_posix(),
            prompt=None,
            compilable_statement=lemma_statement,
            attempts=[],
        )

    current_statement = lemma_statement
    current_messages = initial_messages
    current_runtime_error = initial_runtime_error
    history = ""
    last_prompt: str | None = None

    for trial in range(1, max_trials + 1):
        history = (
            f"{history}\n {current_statement} \n "
            f"{stringify_feedback(current_messages, current_runtime_error)} \n"
        )
        last_prompt = build_fix_prompt(history, prompt_variant)
        response_text = llm.generate(last_prompt)
        candidate_statement = extract_lean_code_after_marker(response_text, MARKER).strip()
        if not candidate_statement:
            attempts.append(
                AttemptRecord(
                    trial=trial,
                    prompt=last_prompt,
                    response=response_text,
                    candidate_statement="",
                    compiler_messages=[],
                    duplicate_declaration=False,
                    runtime_error="Model response did not contain Lean code after the marker.",
                )
            )
            continue

        compiler_raw = lean_client.check(candidate_statement, timeout=timeout)
        compiler_messages, compiler_runtime_error = collect_compiler_messages(compiler_raw)
        duplicate_declaration = has_duplicate_declaration(compiler_messages)
        attempts.append(
            AttemptRecord(
                trial=trial,
                prompt=last_prompt,
                response=response_text,
                candidate_statement=candidate_statement,
                compiler_messages=compiler_messages,
                duplicate_declaration=duplicate_declaration,
                runtime_error=compiler_runtime_error,
            )
        )

        if duplicate_declaration:
            return FileResult(
                status="duplicate_declaration",
                num_trials=-1,
                input_file=input_file.as_posix(),
                output_file=output_file.as_posix(),
                prompt=last_prompt,
                compilable_statement=None,
                attempts=attempts,
            )
        if not has_error(compiler_messages, compiler_runtime_error):
            return FileResult(
                status="success",
                num_trials=trial,
                input_file=input_file.as_posix(),
                output_file=output_file.as_posix(),
                prompt=last_prompt,
                compilable_statement=candidate_statement,
                attempts=attempts,
            )

        current_statement = candidate_statement
        current_messages = compiler_messages
        current_runtime_error = compiler_runtime_error

    return FileResult(
        status="timeout",
        num_trials=-2,
        input_file=input_file.as_posix(),
        output_file=output_file.as_posix(),
        prompt=last_prompt,
        compilable_statement=None,
        attempts=attempts,
    )


def process_one_file(
    input_file: Path,
    input_dir: Path,
    output_dir: Path,
    model: str,
    max_completion_tokens: int,
    base_url: str | None,
    reasoning_effort: str | None,
    kimina_url: str,
    max_trials: int,
    timeout: int,
    prompt_variant: str,
    overwrite: bool,
) -> tuple[str, str]:
    rel_path = input_file.relative_to(input_dir)
    output_lean_file = output_dir / rel_path
    output_json_file = output_lean_file.with_suffix(".json")

    if output_json_file.exists() and not overwrite:
        return input_file.as_posix(), "skipped_existing"

    output_lean_file.parent.mkdir(parents=True, exist_ok=True)
    lemma_statement = input_file.read_text(encoding="utf-8")
    llm = OpenAILLM(
        model=model,
        max_completion_tokens=max_completion_tokens,
        base_url=base_url,
        reasoning_effort=reasoning_effort,
    )
    lean_client = DirectKiminaClient(api_url=kimina_url)
    result = fix_lemma(
        lemma_statement=lemma_statement,
        llm=llm,
        lean_client=lean_client,
        max_trials=max_trials,
        timeout=timeout,
        prompt_variant=prompt_variant,
        input_file=input_file,
        output_file=output_lean_file,
    )

    if result.compilable_statement is not None:
        output_lean_file.write_text(result.compilable_statement, encoding="utf-8")
    elif output_lean_file.exists():
        output_lean_file.unlink()

    output_json_file.write_text(
        json.dumps(
            {
                "status": result.status,
                "num_trials": result.num_trials,
                "input_file": result.input_file,
                "output_file": result.output_file,
                "prompt": result.prompt,
                "compilable_statement": result.compilable_statement,
                "attempts": [asdict(attempt) for attempt in result.attempts],
            },
            ensure_ascii=False,
            indent=2,
        ),
        encoding="utf-8",
    )
    return input_file.as_posix(), result.status


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(
        description="Formalize a single Batch4 topic with optional sharding."
    )
    parser.add_argument(
        "--input-dir",
        default=(PROJECT_ROOT / "mathlib4-lemma/Batch4/MathlibLemmaCorrect").as_posix(),
    )
    parser.add_argument(
        "--output-dir",
        default=(PROJECT_ROOT / "mathlib4-lemma/Batch4/MathlibLemmaCompilableCompleteConditions").as_posix(),
    )
    parser.add_argument("--topic", required=True)
    parser.add_argument("--model", default=os.environ.get("OPENAI_MODEL", "gpt-5.1"))
    parser.add_argument("--base-url", default=os.environ.get("OPENAI_BASE_URL"))
    parser.add_argument("--reasoning-effort", default=os.environ.get("OPENAI_REASONING_EFFORT"))
    parser.add_argument("--max-completion-tokens", type=int, default=50000)
    parser.add_argument("--kimina-url", default=os.environ.get("KIMINA_URL", "http://localhost:8004"))
    parser.add_argument("--max-trials", type=int, default=10)
    parser.add_argument("--timeout", type=int, default=6000)
    parser.add_argument("--workers", type=int, default=1)
    parser.add_argument(
        "--prompt-variant",
        choices=["original", "complete_conditions"],
        default="complete_conditions",
    )
    parser.add_argument("--num-shards", type=int, default=1)
    parser.add_argument("--shard-index", type=int, default=0)
    parser.add_argument("--overwrite", action="store_true")
    return parser.parse_args()


def main() -> None:
    args = parse_args()
    input_dir = Path(args.input_dir).resolve()
    output_dir = Path(args.output_dir).resolve()
    topic_dir = input_dir / args.topic
    input_files = sorted(topic_dir.rglob("*.lean"))
    if not input_files:
        raise ValueError(f"No .lean files found under topic {topic_dir}")
    input_files = select_shard_files(
        input_files=input_files,
        num_shards=args.num_shards,
        shard_index=args.shard_index,
    )

    output_dir.mkdir(parents=True, exist_ok=True)
    summary_counter: Counter[str] = Counter()
    processed: list[dict[str, str]] = []

    print(f"Topic: {args.topic}", flush=True)
    print(f"Kimina: {args.kimina_url}", flush=True)
    print(
        f"Shard: {args.shard_index}/{args.num_shards} ({len(input_files)} files in this shard)",
        flush=True,
    )

    if args.workers == 1:
        for index, input_file in enumerate(input_files, start=1):
            path_str, status = process_one_file(
                input_file=input_file,
                input_dir=input_dir,
                output_dir=output_dir,
                model=args.model,
                max_completion_tokens=args.max_completion_tokens,
                base_url=args.base_url,
                reasoning_effort=args.reasoning_effort,
                kimina_url=args.kimina_url,
                max_trials=args.max_trials,
                timeout=args.timeout,
                prompt_variant=args.prompt_variant,
                overwrite=args.overwrite,
            )
            summary_counter[status] += 1
            processed.append({"file": path_str, "status": status})
            print(f"[{index}/{len(input_files)}] {status}: {path_str}", flush=True)
    else:
        with ThreadPoolExecutor(max_workers=args.workers) as executor:
            futures = {
                executor.submit(
                    process_one_file,
                    input_file=input_file,
                    input_dir=input_dir,
                    output_dir=output_dir,
                    model=args.model,
                    max_completion_tokens=args.max_completion_tokens,
                    base_url=args.base_url,
                    reasoning_effort=args.reasoning_effort,
                    kimina_url=args.kimina_url,
                    max_trials=args.max_trials,
                    timeout=args.timeout,
                    prompt_variant=args.prompt_variant,
                    overwrite=args.overwrite,
                ): input_file
                for input_file in input_files
            }
            for index, future in enumerate(as_completed(futures), start=1):
                path_str, status = future.result()
                summary_counter[status] += 1
                processed.append({"file": path_str, "status": status})
                print(f"[{index}/{len(input_files)}] {status}: {path_str}", flush=True)

    summary_path = output_dir / f"_summary_{args.topic.replace('/', '__')}_shard_{args.shard_index}_of_{args.num_shards}.json"
    summary_path.write_text(
        json.dumps(
            {
                "input_dir": input_dir.as_posix(),
                "output_dir": output_dir.as_posix(),
                "topic": args.topic,
                "model": args.model,
                "kimina_url": args.kimina_url,
                "max_trials": args.max_trials,
                "timeout": args.timeout,
                "workers": args.workers,
                "prompt_variant": args.prompt_variant,
                "num_shards": args.num_shards,
                "shard_index": args.shard_index,
                "counts": dict(summary_counter),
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
