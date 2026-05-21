import argparse
import json
import os
import random
import shutil
from collections import Counter
from concurrent.futures import ThreadPoolExecutor, as_completed
from dataclasses import asdict, dataclass
from datetime import datetime
from pathlib import Path
from typing import Any
from uuid import uuid4

import httpx
from openai import OpenAI

from components.lean_utils import extract_lean_code_after_marker


CURRENT_DIR = Path(__file__).resolve().parent
SUPPLEMENTARY_PIPELINE_ROOT = CURRENT_DIR.parent
REPO_ROOT = CURRENT_DIR.parents[3]
DEFAULT_BATCH_ROOT = REPO_ROOT / "mathlib4-lemma" / "Batch4"
DEFAULT_MATHLIB_ROOT = REPO_ROOT / "mathlib4" / "Mathlib"

DEFAULT_SELECTED_TOPIC_ENTRIES = [
    "LinearAlgebra/Matrix/SemiringInverse.lean",
    "LinearAlgebra/Finsupp/Pi.lean",
    "NumberTheory/NumberField/Norm.lean",
    "RingTheory/Polynomial/HilbertPoly.lean",
    "Algebra/Polynomial/Taylor.lean",
]

GENERATE_MARKER = "brainstormed mathlib lemmas"
FORMALIZE_MARKER = "error-free code"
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
        temperature: float | None = None,
        top_p: float | None = None,
    ) -> None:
        api_key = os.environ.get("OPENAI_API_KEY")
        if not api_key:
            raise ValueError("Missing OPENAI_API_KEY")
        self.client = OpenAI(api_key=api_key, base_url=base_url)
        self.model = model
        self.max_completion_tokens = max_completion_tokens
        self.reasoning_effort = reasoning_effort
        self.temperature = temperature
        self.top_p = top_p

    def generate(self, prompt: str) -> str:
        request: dict[str, Any] = {
            "model": self.model,
            "messages": [{"role": "user", "content": prompt}],
            "max_completion_tokens": self.max_completion_tokens,
        }
        if self.reasoning_effort:
            request["reasoning_effort"] = self.reasoning_effort
        if self.temperature is not None:
            request["temperature"] = self.temperature
        if self.top_p is not None:
            request["top_p"] = self.top_p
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


def write_json(path: Path, data: dict[str, Any]) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(data, ensure_ascii=False, indent=2), encoding="utf-8")


def ensure_selected_topics_file(path: Path) -> None:
    if path.exists():
        return
    write_json(
        path,
        {
            "created_at": datetime.now().isoformat(),
            "mathlib_root": str(DEFAULT_MATHLIB_ROOT.relative_to(REPO_ROOT)),
            "selected_topics": DEFAULT_SELECTED_TOPIC_ENTRIES,
        },
    )


def load_selected_topic_entries(path: Path) -> list[str]:
    data = json.loads(path.read_text(encoding="utf-8"))
    topics = data.get("selected_topics") or []
    if not isinstance(topics, list) or not topics:
        raise ValueError(f"No selected_topics found in {path}")
    return [str(topic) for topic in topics]


def normalize_topic_sources(mathlib_root: Path, topic_entries: list[str]) -> list[Path]:
    resolved: list[Path] = []
    for entry in topic_entries:
        candidate = mathlib_root / entry
        if candidate.is_file():
            resolved.append(candidate)
            continue
        if candidate.with_suffix(".lean").is_file():
            resolved.append(candidate.with_suffix(".lean"))
            continue
        if candidate.is_dir():
            children = sorted(candidate.rglob("*.lean"))
            if not children:
                raise ValueError(f"No .lean children under topic directory {candidate}")
            resolved.extend(children)
            continue
        raise ValueError(f"Topic entry does not resolve to a file or directory: {entry}")
    return sorted(dict.fromkeys(resolved))


def split_lemmas_impl(text: str) -> list[str]:
    def ensure_trailing_newline(value: str) -> str:
        return value if not value or value.endswith("\n") else value + "\n"

    import re

    import_match = re.match(r"(?:\s*import[^\n]+\n)+", text)
    import_end = import_match.end() if import_match else 0
    imports_block = ensure_trailing_newline(import_match.group(0) if import_match else "")

    namespace_match = re.search(r"^\s*namespace\s+[^\n]+", text, flags=re.MULTILINE)
    if namespace_match:
        namespace_line_end = text.find("\n", namespace_match.end())
        if namespace_line_end == -1:
            namespace_line_end = namespace_match.end()
        else:
            namespace_line_end += 1
    else:
        namespace_line_end = import_end

    closing_match = None
    for match in re.finditer(r"^\s*end\b.*", text, flags=re.MULTILINE):
        closing_match = match

    closing_start = closing_match.start() if closing_match else len(text)
    closing_text = text[closing_start:]

    body = text[namespace_line_end:closing_start]
    if not body.strip():
        return []

    lemma_pattern = re.compile(r"(?m)^\s*(?:theorem|lemma)\b")
    lemma_matches = list(lemma_pattern.finditer(body))
    if not lemma_matches:
        return []

    def extend_to_context(start_idx: int) -> int:
        block_start = start_idx
        while True:
            doc_start = body.rfind("/--", 0, block_start)
            if doc_start == -1:
                break
            doc_end = body.find("-/", doc_start, block_start)
            if doc_end == -1 or body[doc_end + 2 : block_start].strip():
                break
            block_start = doc_start
        pos = block_start
        while pos > 0:
            prev_newline = body.rfind("\n", 0, pos - 1)
            line_start = 0 if prev_newline == -1 else prev_newline + 1
            segment = body[line_start:pos]
            stripped = segment.strip()
            if not stripped:
                pos = line_start
                continue
            if stripped.startswith("--") or stripped.startswith("@"):
                pos = line_start
                continue
            break
        return pos

    lemma_starts = [extend_to_context(m.start()) for m in lemma_matches]
    context = body[: lemma_starts[0]]
    prefix = text[import_end:namespace_line_end] + context
    prefix = ensure_trailing_newline(prefix)
    closing_text = ensure_trailing_newline(closing_text) if closing_text else ""

    lemma_chunks = []
    for idx, start in enumerate(lemma_starts):
        end = lemma_starts[idx + 1] if idx + 1 < len(lemma_starts) else len(body)
        lemma_body = body[start:end].strip()
        if not lemma_body:
            continue
        snippet = prefix + lemma_body
        snippet = ensure_trailing_newline(snippet)
        if closing_text:
            if not snippet.endswith("\n") and not closing_text.startswith("\n"):
                snippet += "\n"
            snippet += closing_text
        lemma_chunks.append(f"{imports_block}\n{snippet}")
    return lemma_chunks


def collect_messages(raw_response: dict[str, Any]) -> tuple[list[dict[str, Any]], str | None]:
    try:
        result = (raw_response.get("results") or [])[0]
    except Exception:
        return [], "Malformed Kimina response"
    runtime_error = str(result.get("error")) if result.get("error") else None
    response = result.get("response") or {}
    messages = response.get("messages") or []
    return [message for message in messages if isinstance(message, dict)], runtime_error


def has_error(messages: list[dict[str, Any]], runtime_error: str | None) -> bool:
    return bool(runtime_error) or any(msg.get("severity") == "error" for msg in messages)


def has_duplicate_declaration(messages: list[dict[str, Any]]) -> bool:
    return any("has already been declared" in str(msg) for msg in messages)


ORIGINAL_FORMALIZE_SUFFIX = (
    "Try your best to fix the errors. You are using Lean 4. "
    "Do not overthink. Try to add missing stuff first in the errors. "
    "Never try to prove the lemma. There is no need to prove it. Just put a sorry. "
    "Focus on making the lemma statement compilable. "
    "Do not make any assumption on the environment variables. "
    "Make sure the lemma statement is self-contained. "
    "You can assume every related file is already imported so do not add any new import. "
    "But the namesapce may not be opened properly. "
)


COMPLETE_CONDITIONS_FORMALIZE_SUFFIX = (
    ORIGINAL_FORMALIZE_SUFFIX
    + "Do not wrap the result in a namespace, section, or other extra commands. "
    + "After any import lines, return exactly one lemma/theorem command only. "
    + "If the original lemma name is invalid or already declared, rename the lemma itself to a fresh unqualified name instead of adding a namespace wrapper. "
    + "Make sure all necessary conditions, hypotheses, typeclass assumptions, side conditions, "
    + "and variable binders are explicitly included. "
)


def build_formalize_prompt(history: str, variant: str) -> str:
    if variant == "original":
        suffix = ORIGINAL_FORMALIZE_SUFFIX
    elif variant == "complete_conditions":
        suffix = COMPLETE_CONDITIONS_FORMALIZE_SUFFIX
    else:
        raise ValueError(f"Unknown formalize variant: {variant}")
    return (
        f"{history} {suffix}At the end of your response, start a newline with "
        f"'{FORMALIZE_MARKER}' and then write down the error-free lean code."
    )


def stage_dirs(batch_root: Path, compilable_dir_name: str, proved_dir_name: str) -> dict[str, Path]:
    return {
        "batch_root": batch_root,
        "selected_topics": batch_root / "SelectedTopics",
        "mathlib_lemma": batch_root / "MathlibLemma",
        "split": batch_root / "MathlibLemmaSplit",
        "correct": batch_root / "MathlibLemmaCorrect",
        "compilable": batch_root / compilable_dir_name,
        "proved": batch_root / proved_dir_name,
    }


def prepare_batch(
    batch_root: Path,
    mathlib_root: Path,
    selected_topics_file: Path,
    compilable_dir_name: str,
    proved_dir_name: str,
    overwrite: bool,
) -> dict[str, Any]:
    ensure_selected_topics_file(selected_topics_file)
    topic_entries = load_selected_topic_entries(selected_topics_file)
    topic_sources = normalize_topic_sources(mathlib_root, topic_entries)
    dirs = stage_dirs(batch_root, compilable_dir_name, proved_dir_name)
    for path in dirs.values():
        path.mkdir(parents=True, exist_ok=True)

    copied: list[str] = []
    for source in topic_sources:
        rel = source.relative_to(mathlib_root)
        target = dirs["selected_topics"] / rel
        target.parent.mkdir(parents=True, exist_ok=True)
        if overwrite or not target.exists():
            shutil.copy2(source, target)
        copied.append(rel.as_posix())

    summary = {
        "created_at": datetime.now().isoformat(),
        "mathlib_root": mathlib_root.as_posix(),
        "selected_topics_file": selected_topics_file.as_posix(),
        "selected_topic_entries": topic_entries,
        "normalized_topic_files": copied,
        "directories": {name: path.as_posix() for name, path in dirs.items()},
    }
    write_json(batch_root / "_experiment.json", summary)
    return summary


def generate_prompt(topic_text: str, variant: str) -> str:
    prefix = f"{topic_text}\n "
    suffix = (
        "You can sketch your plan for brainstorming lemmas first in natural language. After your thinking process, "
        f'start a new line and write down "{GENERATE_MARKER}". You will then start with "import Mathlib" and do not '
        "add any other imports. Do not add namespace or section. Then write down the lemmas you figure out."
    )
    if variant == "folklore":
        body = (
            "The lean file above contains many basic lemmas but not all of them. Many are still missing. "
            "I am frequently surprised that some very obvious lemmas are not formalized yet. Try to figure out those lemmas. "
            "You can guess based on the names of existing ones or try to make analogue of existing ones. "
            "When you brainstorm the lemmas, think not only the topic of the file itself but also how it may interact "
            "with topics of other files. You will write the statement of the lemmas in Lean. Do not try to prove the lemma "
            "at all. Just put a sorry. Generate at least 100 lemmas. Make sure the lemmas you generate are diverse and are "
            "not just repeating each other. Make sure they are not merely renaming existing lemmas in Mathlib. Make sure "
            "they cannot be trivially proved by just using simp, trivial, or aesop. "
        )
    elif variant == "generic":
        body = (
            "Based on the Lean file above, brainstorm plausible new conjectures or lemma statements that could be useful "
            "additions to the library. Write the statements in Lean and do not try to prove them; use sorry. "
            "Generate at least 100 lemmas. Make them diverse, nontrivial, and avoid simply restating or trivially renaming "
            "existing lemmas. "
        )
    else:
        raise ValueError(f"Unknown generate variant: {variant}")
    return prefix + body + suffix


def correctness_prompt(lemma_text: str) -> str:
    return (
        f"{lemma_text}\n You are given a statement in Lean. Use your best judgement to decide whether this "
        "statement is mathematically correct. You do not need to care about whether the lean grammar is correct "
        "or whether you can prove it in Lean. Outline your rationale. After your thinking process, at the end of "
        "your response, start a new line and use 'correct' or 'wrong' to indicate your assessment."
    )


def proof_prompt(lemma_statement: str, history: str) -> str:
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


def list_files(base: Path, pattern: str = "*.lean") -> list[Path]:
    if not base.exists():
        return []
    return sorted(base.rglob(pattern))


def select_shard_files(files: list[Path], num_shards: int, shard_index: int) -> list[Path]:
    if num_shards <= 0:
        raise ValueError("--num-shards must be positive")
    if not 0 <= shard_index < num_shards:
        raise ValueError("--shard-index must satisfy 0 <= shard-index < num-shards")
    if num_shards == 1:
        return files
    return [file for idx, file in enumerate(files) if idx % num_shards == shard_index]


def run_generate(
    dirs: dict[str, Path],
    model: str,
    max_completion_tokens: int,
    base_url: str | None,
    reasoning_effort: str | None,
    generate_prompt_variant: str,
    overwrite: bool,
) -> dict[str, Any]:
    llm = OpenAILLM(
        model=model,
        max_completion_tokens=max_completion_tokens,
        base_url=base_url,
        reasoning_effort=reasoning_effort,
    )
    results: list[dict[str, Any]] = []
    counts: Counter[str] = Counter()

    for source_file in list_files(dirs["selected_topics"]):
        rel = source_file.relative_to(dirs["selected_topics"])
        target_lean = dirs["mathlib_lemma"] / rel
        target_json = target_lean.with_suffix(".json")
        if target_json.exists() and not overwrite:
            counts["skipped_existing"] += 1
            results.append({"topic": rel.as_posix(), "status": "skipped_existing"})
            continue

        prompt = generate_prompt(
            source_file.read_text(encoding="utf-8"),
            variant=generate_prompt_variant,
        )
        response = llm.generate(prompt)
        generated = extract_lean_code_after_marker(response, GENERATE_MARKER).strip()
        status = "success" if generated else "empty_generation"
        if generated:
            target_lean.parent.mkdir(parents=True, exist_ok=True)
            target_lean.write_text(generated + "\n", encoding="utf-8")
        write_json(
            target_json,
            {
                "status": status,
                "topic": rel.as_posix(),
                "generate_prompt_variant": generate_prompt_variant,
                "source_file": source_file.as_posix(),
                "output_file": target_lean.as_posix(),
                "prompt": prompt,
                "response": response,
                "generated_text": generated,
            },
        )
        counts[status] += 1
        results.append({"topic": rel.as_posix(), "status": status})

    summary = {
        "stage": "generate",
        "generate_prompt_variant": generate_prompt_variant,
        "counts": dict(counts),
        "results": results,
    }
    write_json(dirs["mathlib_lemma"] / "_summary.json", summary)
    return summary


def run_split(dirs: dict[str, Path], overwrite: bool) -> dict[str, Any]:
    counts: Counter[str] = Counter()
    results: list[dict[str, Any]] = []
    for generated_file in list_files(dirs["mathlib_lemma"]):
        if generated_file.name == "_summary.json":
            continue
        rel = generated_file.relative_to(dirs["mathlib_lemma"]).with_suffix("")
        output_folder = dirs["split"] / rel
        chunks = split_lemmas_impl(generated_file.read_text(encoding="utf-8"))
        if output_folder.exists() and overwrite:
            shutil.rmtree(output_folder)
        output_folder.mkdir(parents=True, exist_ok=True)
        for idx, chunk in enumerate(chunks):
            (output_folder / f"{idx}.lean").write_text(chunk, encoding="utf-8")
        counts["topics"] += 1
        counts["lemmas"] += len(chunks)
        results.append(
            {
                "topic": rel.as_posix(),
                "output_folder": output_folder.as_posix(),
                "num_lemmas": len(chunks),
            }
        )
    summary = {"stage": "split", "counts": dict(counts), "results": results}
    write_json(dirs["split"] / "_summary.json", summary)
    return summary


def run_judge(
    dirs: dict[str, Path],
    model: str,
    max_completion_tokens: int,
    base_url: str | None,
    reasoning_effort: str | None,
    overwrite: bool,
    workers: int,
    num_shards: int,
    shard_index: int,
) -> dict[str, Any]:
    split_files = [p for p in list_files(dirs["split"]) if p.parent.name != "_summary"]
    split_files = select_shard_files(split_files, num_shards=num_shards, shard_index=shard_index)
    counts: Counter[str] = Counter()
    results: list[dict[str, Any]] = []

    def judge_one(input_file: Path) -> tuple[str, str]:
        rel = input_file.relative_to(dirs["split"])
        target_lean = dirs["correct"] / rel
        target_json = target_lean.with_suffix(".json")
        if target_json.exists() and not overwrite:
            return rel.as_posix(), "skipped_existing"
        llm = OpenAILLM(
            model=model,
            max_completion_tokens=max_completion_tokens,
            base_url=base_url,
            reasoning_effort=reasoning_effort,
        )
        lemma_text = input_file.read_text(encoding="utf-8")
        prompt = correctness_prompt(lemma_text)
        response = llm.generate(prompt)
        last_line = response.strip().splitlines()[-1].strip().lower() if response.strip() else ""
        is_correct = last_line.startswith("correct")
        target_json.parent.mkdir(parents=True, exist_ok=True)
        if is_correct:
            target_lean.write_text(lemma_text, encoding="utf-8")
        elif target_lean.exists():
            target_lean.unlink()
        write_json(
            target_json,
            {
                "status": "correct" if is_correct else "wrong",
                "input_file": input_file.as_posix(),
                "output_file": target_lean.as_posix(),
                "prompt": prompt,
                "response": response,
            },
        )
        return rel.as_posix(), "correct" if is_correct else "wrong"

    if workers == 1:
        for input_file in split_files:
            rel, status = judge_one(input_file)
            counts[status] += 1
            results.append({"file": rel, "status": status})
    else:
        with ThreadPoolExecutor(max_workers=workers) as executor:
            futures = {executor.submit(judge_one, p): p for p in split_files}
            for future in as_completed(futures):
                rel, status = future.result()
                counts[status] += 1
                results.append({"file": rel, "status": status})

    summary = {"stage": "judge", "counts": dict(counts), "results": sorted(results, key=lambda x: x["file"])}
    write_json(dirs["correct"] / "_summary.json", summary)
    return summary


def run_formalize(
    dirs: dict[str, Path],
    model: str,
    max_completion_tokens: int,
    base_url: str | None,
    reasoning_effort: str | None,
    kimina_url: str,
    max_trials: int,
    timeout: int,
    prompt_variant: str,
    overwrite: bool,
    workers: int,
    num_shards: int,
    shard_index: int,
) -> dict[str, Any]:
    correct_files = [p for p in list_files(dirs["correct"]) if p.suffix == ".lean"]
    correct_files = select_shard_files(correct_files, num_shards=num_shards, shard_index=shard_index)
    counts: Counter[str] = Counter()
    results: list[dict[str, Any]] = []

    def formalize_one(input_file: Path) -> tuple[str, str]:
        rel = input_file.relative_to(dirs["correct"])
        output_lean = dirs["compilable"] / rel
        output_json = output_lean.with_suffix(".json")
        if output_json.exists() and not overwrite:
            return rel.as_posix(), "skipped_existing"

        llm = OpenAILLM(
            model=model,
            max_completion_tokens=max_completion_tokens,
            base_url=base_url,
            reasoning_effort=reasoning_effort,
        )
        kimina = DirectKiminaClient(api_url=kimina_url)
        lemma_statement = input_file.read_text(encoding="utf-8")
        attempts: list[AttemptRecord] = []

        raw = kimina.check(lemma_statement, timeout)
        messages, runtime_error = collect_messages(raw)
        if has_duplicate_declaration(messages):
            write_json(
                output_json,
                {
                    "status": "duplicate_declaration",
                    "input_file": input_file.as_posix(),
                    "output_file": output_lean.as_posix(),
                    "num_trials": -1,
                    "attempts": [],
                },
            )
            return rel.as_posix(), "duplicate_declaration"
        if not has_error(messages, runtime_error):
            output_lean.parent.mkdir(parents=True, exist_ok=True)
            output_lean.write_text(lemma_statement, encoding="utf-8")
            write_json(
                output_json,
                {
                    "status": "already_compilable",
                    "input_file": input_file.as_posix(),
                    "output_file": output_lean.as_posix(),
                    "num_trials": 0,
                    "compilable_statement": lemma_statement,
                    "attempts": [],
                },
            )
            return rel.as_posix(), "already_compilable"

        current_statement = lemma_statement
        history = ""
        last_prompt = None
        for trial in range(1, max_trials + 1):
            history = f"{history}\n {current_statement} \n {runtime_error or str(messages)} \n"
            last_prompt = build_formalize_prompt(history, prompt_variant)
            response = llm.generate(last_prompt)
            candidate = extract_lean_code_after_marker(response, FORMALIZE_MARKER).strip()
            if not candidate:
                attempts.append(
                    AttemptRecord(
                        trial=trial,
                        prompt=last_prompt,
                        response=response,
                        candidate="",
                        messages=[],
                        runtime_error="Missing Lean code after formalize marker",
                    )
                )
                continue
            raw = kimina.check(candidate, timeout)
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
            if has_duplicate_declaration(messages):
                write_json(
                    output_json,
                    {
                        "status": "duplicate_declaration",
                        "input_file": input_file.as_posix(),
                        "output_file": output_lean.as_posix(),
                        "num_trials": -1,
                        "prompt": last_prompt,
                        "attempts": [asdict(a) for a in attempts],
                    },
                )
                return rel.as_posix(), "duplicate_declaration"
            if not has_error(messages, runtime_error):
                output_lean.parent.mkdir(parents=True, exist_ok=True)
                output_lean.write_text(candidate, encoding="utf-8")
                write_json(
                    output_json,
                    {
                        "status": "success",
                        "input_file": input_file.as_posix(),
                        "output_file": output_lean.as_posix(),
                        "num_trials": trial,
                        "prompt": last_prompt,
                        "compilable_statement": candidate,
                        "attempts": [asdict(a) for a in attempts],
                    },
                )
                return rel.as_posix(), "success"
            current_statement = candidate

        write_json(
            output_json,
            {
                "status": "timeout",
                "input_file": input_file.as_posix(),
                "output_file": output_lean.as_posix(),
                "num_trials": -2,
                "prompt": last_prompt,
                "attempts": [asdict(a) for a in attempts],
            },
        )
        return rel.as_posix(), "timeout"

    if workers == 1:
        for input_file in correct_files:
            rel, status = formalize_one(input_file)
            counts[status] += 1
            results.append({"file": rel, "status": status})
    else:
        with ThreadPoolExecutor(max_workers=workers) as executor:
            futures = {executor.submit(formalize_one, p): p for p in correct_files}
            for future in as_completed(futures):
                rel, status = future.result()
                counts[status] += 1
                results.append({"file": rel, "status": status})

    summary = {
        "stage": "formalize",
        "prompt_variant": prompt_variant,
        "counts": dict(counts),
        "results": sorted(results, key=lambda x: x["file"]),
    }
    write_json(dirs["compilable"] / "_summary.json", summary)
    return summary


def run_prove(
    dirs: dict[str, Path],
    model: str,
    max_completion_tokens: int,
    base_url: str | None,
    reasoning_effort: str | None,
    kimina_url: str,
    max_trials: int,
    timeout: int,
    overwrite: bool,
    workers: int,
    num_shards: int,
    shard_index: int,
) -> dict[str, Any]:
    compilable_files = [p for p in list_files(dirs["compilable"]) if p.suffix == ".lean"]
    compilable_files = select_shard_files(compilable_files, num_shards=num_shards, shard_index=shard_index)
    counts: Counter[str] = Counter()
    results: list[dict[str, Any]] = []

    def prove_one(input_file: Path) -> tuple[str, str]:
        rel = input_file.relative_to(dirs["compilable"])
        output_lean = dirs["proved"] / rel
        output_json = output_lean.with_suffix(".json")
        if output_json.exists() and not overwrite:
            return rel.as_posix(), "skipped_existing"

        llm = OpenAILLM(
            model=model,
            max_completion_tokens=max_completion_tokens,
            base_url=base_url,
            reasoning_effort=reasoning_effort,
        )
        kimina = DirectKiminaClient(api_url=kimina_url)
        lemma_statement = input_file.read_text(encoding="utf-8")
        history = ""
        attempts: list[AttemptRecord] = []
        last_prompt = None

        for trial in range(1, max_trials + 1):
            last_prompt = proof_prompt(lemma_statement, history)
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

            raw = kimina.check(candidate, timeout)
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
                write_json(
                    output_json,
                    {
                        "status": "success",
                        "input_file": input_file.as_posix(),
                        "output_file": output_lean.as_posix(),
                        "num_trials": trial,
                        "prompt": last_prompt,
                        "lemma_proof": candidate,
                        "attempts": [asdict(a) for a in attempts],
                    },
                )
                return rel.as_posix(), "success"
            history = f"{history}\n {candidate} \n {runtime_error or str(messages)} \n"

        write_json(
            output_json,
            {
                "status": "timeout",
                "input_file": input_file.as_posix(),
                "output_file": output_lean.as_posix(),
                "num_trials": -2,
                "prompt": last_prompt,
                "attempts": [asdict(a) for a in attempts],
            },
        )
        return rel.as_posix(), "timeout"

    if workers == 1:
        for input_file in compilable_files:
            rel, status = prove_one(input_file)
            counts[status] += 1
            results.append({"file": rel, "status": status})
    else:
        with ThreadPoolExecutor(max_workers=workers) as executor:
            futures = {executor.submit(prove_one, p): p for p in compilable_files}
            for future in as_completed(futures):
                rel, status = future.result()
                counts[status] += 1
                results.append({"file": rel, "status": status})

    summary = {"stage": "prove", "counts": dict(counts), "results": sorted(results, key=lambda x: x["file"])}
    write_json(dirs["proved"] / "_summary.json", summary)
    return summary


def parse_stage_list(stage_arg: str) -> list[str]:
    if stage_arg == "all":
        return ["prepare", "generate", "split", "judge", "formalize", "prove"]
    stages = [stage.strip() for stage in stage_arg.split(",") if stage.strip()]
    valid = {"prepare", "generate", "split", "judge", "formalize", "prove"}
    invalid = [stage for stage in stages if stage not in valid]
    if invalid:
        raise ValueError(f"Invalid stages: {invalid}")
    return stages


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(
        description=(
            "Run a standalone Batch4 full pipeline on five new mathlib topics: "
            "generate, split, judge, formalize, and prove, all using gpt-5.1."
        )
    )
    parser.add_argument("--batch-root", default=DEFAULT_BATCH_ROOT.as_posix())
    parser.add_argument("--mathlib-root", default=DEFAULT_MATHLIB_ROOT.as_posix())
    parser.add_argument("--selected-topics-file", default=None)
    parser.add_argument("--stages", default="all")
    parser.add_argument("--model", default=os.environ.get("OPENAI_MODEL", "gpt-5.1"))
    parser.add_argument("--base-url", default=os.environ.get("OPENAI_BASE_URL"))
    parser.add_argument("--reasoning-effort", default=os.environ.get("OPENAI_REASONING_EFFORT"))
    parser.add_argument("--max-completion-tokens", type=int, default=50000)
    parser.add_argument("--generate-prompt-variant", choices=["folklore", "generic"], default="folklore")
    parser.add_argument("--formalize-prompt-variant", choices=["original", "complete_conditions"], default="complete_conditions")
    parser.add_argument("--kimina-url", default=os.environ.get("KIMINA_URL", "http://localhost:8004"))
    parser.add_argument("--formalize-max-trials", type=int, default=10)
    parser.add_argument("--prove-max-trials", type=int, default=3)
    parser.add_argument("--timeout", type=int, default=6000)
    parser.add_argument("--workers", type=int, default=1)
    parser.add_argument("--num-shards", type=int, default=1)
    parser.add_argument("--shard-index", type=int, default=0)
    parser.add_argument("--overwrite", action="store_true")
    return parser.parse_args()


def main() -> None:
    args = parse_args()
    batch_root = Path(args.batch_root).resolve()
    mathlib_root = Path(args.mathlib_root).resolve()
    selected_topics_file = (
        Path(args.selected_topics_file).resolve()
        if args.selected_topics_file
        else batch_root / "_selected_topics.json"
    )
    stages = parse_stage_list(args.stages)
    compilable_dir_name = (
        "MathlibLemmaCompilableCompleteConditions"
        if args.formalize_prompt_variant == "complete_conditions"
        else "MathlibLemmaCompilable"
    )
    proved_dir_name = "MathlibLemmaProvedGPT51"
    dirs = stage_dirs(batch_root, compilable_dir_name, proved_dir_name)

    if "prepare" in stages:
        summary = prepare_batch(
            batch_root=batch_root,
            mathlib_root=mathlib_root,
            selected_topics_file=selected_topics_file,
            compilable_dir_name=compilable_dir_name,
            proved_dir_name=proved_dir_name,
            overwrite=args.overwrite,
        )
        print(f"Prepared batch under {batch_root}", flush=True)
        print(f"Normalized topic files: {len(summary['normalized_topic_files'])}", flush=True)

    if "generate" in stages:
        summary = run_generate(
            dirs=dirs,
            model=args.model,
            max_completion_tokens=args.max_completion_tokens,
            base_url=args.base_url,
            reasoning_effort=args.reasoning_effort,
            generate_prompt_variant=args.generate_prompt_variant,
            overwrite=args.overwrite,
        )
        print(f"Generate counts: {summary['counts']}", flush=True)

    if "split" in stages:
        summary = run_split(dirs=dirs, overwrite=args.overwrite)
        print(f"Split counts: {summary['counts']}", flush=True)

    if "judge" in stages:
        summary = run_judge(
            dirs=dirs,
            model=args.model,
            max_completion_tokens=args.max_completion_tokens,
            base_url=args.base_url,
            reasoning_effort=args.reasoning_effort,
            overwrite=args.overwrite,
            workers=args.workers,
            num_shards=args.num_shards,
            shard_index=args.shard_index,
        )
        if args.num_shards > 1:
            print(f"Judge shard {args.shard_index}/{args.num_shards}", flush=True)
        print(f"Judge counts: {summary['counts']}", flush=True)

    if "formalize" in stages:
        summary = run_formalize(
            dirs=dirs,
            model=args.model,
            max_completion_tokens=args.max_completion_tokens,
            base_url=args.base_url,
            reasoning_effort=args.reasoning_effort,
            kimina_url=args.kimina_url,
            max_trials=args.formalize_max_trials,
            timeout=args.timeout,
            prompt_variant=args.formalize_prompt_variant,
            overwrite=args.overwrite,
            workers=args.workers,
            num_shards=args.num_shards,
            shard_index=args.shard_index,
        )
        if args.num_shards > 1:
            print(f"Formalize shard {args.shard_index}/{args.num_shards}", flush=True)
        print(f"Formalize counts: {summary['counts']}", flush=True)

    if "prove" in stages:
        summary = run_prove(
            dirs=dirs,
            model=args.model,
            max_completion_tokens=args.max_completion_tokens,
            base_url=args.base_url,
            reasoning_effort=args.reasoning_effort,
            kimina_url=args.kimina_url,
            max_trials=args.prove_max_trials,
            timeout=args.timeout,
            overwrite=args.overwrite,
            workers=args.workers,
            num_shards=args.num_shards,
            shard_index=args.shard_index,
        )
        if args.num_shards > 1:
            print(f"Prove shard {args.shard_index}/{args.num_shards}", flush=True)
        print(f"Prove counts: {summary['counts']}", flush=True)


if __name__ == "__main__":
    main()
