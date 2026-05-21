#!/usr/bin/env python3

from __future__ import annotations

import argparse
import json
import re
import shutil
from collections import Counter, defaultdict
from dataclasses import dataclass
from pathlib import Path


PLACEHOLDER_RE = re.compile(r"\b(?:sorry|admit|sorryAx)\b")
TOP_LEVEL_DECL_RE = re.compile(r"^\s*(axiom|constant|opaque)\b", re.M)
LINE_COMMENT_RE = re.compile(r"--.*?$", re.M)
BLOCK_COMMENT_RE = re.compile(r"/-.*?-/", re.S)

DOMAIN_DIRS = ["Foundational", "Applied", "Abstract"]

# Public model names match the `ByModel` directory.
MODEL_SOURCES: list[tuple[str, str]] = [
    ("GPT", "MathlibLemmaProvedGPTLowReasoning"),
    ("GPTReasoning", "MathlibLemmaProvedGPT"),
    ("Goedel", "MathlibLemmaProvedGoedel"),
    ("Kimina", "MathlibLemmaProvedKimina"),
    ("DeepSeek32B", "MathlibLemmaProvedDeepseek"),
    ("DeepSeek70B", "MathlibLemmaProvedDeepseek70B"),
    ("Qwen", "MathlibLemmaProvedQwen"),
]


@dataclass(frozen=True)
class ProofRecord:
    model: str
    domain: str
    rel: str
    num_trials: int
    json_path: Path
    proof_text: str


def normalize_rel_path(rel: Path) -> Path:
    parts: list[str] = []
    for part in rel.parts:
        if parts and parts[-1] == part:
            continue
        parts.append(part)
    return Path(*parts)


def repo_root_from_script() -> Path:
    return Path(__file__).resolve().parents[3]


def parse_args() -> argparse.Namespace:
    repo_root = repo_root_from_script()
    parser = argparse.ArgumentParser(
        description=(
            "Build the strict paper-screened proof library that reproduces the "
            "1506-count selection used in the paper-aligned release."
        )
    )
    parser.add_argument(
        "--source-batches-dir",
        type=Path,
        default=repo_root / "github_upload" / "source_batches",
        help="Directory containing the Foundational/Applied/Abstract batch trees.",
    )
    parser.add_argument(
        "--output-dir",
        type=Path,
        default=repo_root / "github_upload" / "MathlibLemma" / "Proved" / "ProofLibrary",
        help="Directory where the strict merged proof release will be written.",
    )
    parser.add_argument(
        "--benchmark-dir",
        type=Path,
        default=repo_root / "github_upload" / "MathlibLemma" / "Benchmark",
        help="Directory containing the canonical benchmark presentation tree.",
    )
    return parser.parse_args()


def clear_output_dir(output_dir: Path) -> None:
    if not output_dir.exists():
        output_dir.mkdir(parents=True, exist_ok=True)
        return

    for child in output_dir.iterdir():
        if child.name == "README.md":
            continue
        if child.is_dir():
            shutil.rmtree(child)
        else:
            child.unlink()


def strip_lean_comments(text: str) -> str:
    previous = None
    while previous != text:
        previous = text
        text = BLOCK_COMMENT_RE.sub("", text)
    return LINE_COMMENT_RE.sub("", text)


def passes_strict_screen(text: str) -> tuple[bool, dict[str, object]]:
    placeholders = sorted(set(PLACEHOLDER_RE.findall(text)))
    stripped = strip_lean_comments(text)
    top_level = []
    for match in TOP_LEVEL_DECL_RE.finditer(stripped):
        line = stripped[: match.start()].count("\n") + 1
        top_level.append(
            {
                "line": line,
                "text": stripped.splitlines()[line - 1].strip(),
            }
        )

    details = {
        "placeholders": placeholders,
        "top_level_decls": top_level,
    }
    return (not placeholders and not top_level, details)


def load_json(path: Path) -> dict | None:
    try:
        return json.loads(path.read_text(encoding="utf-8"))
    except Exception:
        return None


def load_nontrivial_sets(source_batches_dir: Path) -> dict[str, set[str]]:
    nontrivial: dict[str, set[str]] = {}
    for domain in DOMAIN_DIRS:
        compilable = source_batches_dir / domain / "MathlibLemmaCompilable"
        rels: set[str] = set()
        for lean_file in compilable.rglob("*.lean"):
            if lean_file.with_suffix(".aesop").exists():
                continue
            rels.add(normalize_rel_path(lean_file.relative_to(compilable)).as_posix())
        nontrivial[domain] = rels
    return nontrivial


def collect_records(
    source_batches_dir: Path,
    nontrivial: dict[str, set[str]],
) -> list[ProofRecord]:
    records: list[ProofRecord] = []
    for model, dirname in MODEL_SOURCES:
        for domain in DOMAIN_DIRS:
            proved_dir = source_batches_dir / domain / dirname
            if not proved_dir.is_dir():
                continue
            for json_path in proved_dir.rglob("*.json"):
                if json_path.name == "_summary.json":
                    continue
                rel = normalize_rel_path(
                    json_path.relative_to(proved_dir).with_suffix(".lean")
                ).as_posix()
                if rel not in nontrivial[domain]:
                    continue
                data = load_json(json_path)
                if not data:
                    continue
                num_trials = data.get("num_trials")
                proof_text = data.get("lemma_proof")
                if not isinstance(num_trials, int) or num_trials < 0 or not proof_text:
                    continue
                ok, _ = passes_strict_screen(proof_text)
                if not ok:
                    continue
                records.append(
                    ProofRecord(
                        model=model,
                        domain=domain,
                        rel=rel,
                        num_trials=num_trials,
                        json_path=json_path,
                        proof_text=proof_text,
                    )
                )
    return records


def build_canonical_rel_map(
    nontrivial: dict[str, set[str]],
    benchmark_dir: Path,
) -> dict[tuple[str, str], str]:
    benchmark_paths = [p.relative_to(benchmark_dir).as_posix() for p in benchmark_dir.rglob("*.lean")]
    mapping: dict[tuple[str, str], str] = {}
    for domain in DOMAIN_DIRS:
        for rel in sorted(nontrivial[domain]):
            candidates = [path for path in benchmark_paths if path.endswith(rel)]
            if len(candidates) != 1:
                raise RuntimeError(
                    f"expected exactly one benchmark match for {domain}/{rel}, found {len(candidates)}"
                )
            mapping[(domain, rel)] = candidates[0]
    return mapping


def choose_release(records: list[ProofRecord], max_trial: int = 2) -> list[ProofRecord]:
    model_order = {model: idx for idx, (model, _) in enumerate(MODEL_SOURCES)}
    by_theorem: dict[tuple[str, str], list[ProofRecord]] = defaultdict(list)
    for rec in records:
        if rec.num_trials <= max_trial:
            by_theorem[(rec.domain, rec.rel)].append(rec)

    selected: list[ProofRecord] = []
    for domain in DOMAIN_DIRS:
        domain_paths = sorted(rel for dom, rel in by_theorem if dom == domain)
        for rel in domain_paths:
            candidates = by_theorem[(domain, rel)]
            selected.append(
                sorted(candidates, key=lambda r: (r.num_trials, model_order[r.model]))[0]
            )
    return selected


def write_release(
    selected: list[ProofRecord],
    output_dir: Path,
    source_batches_dir: Path,
    canonical_rel_map: dict[tuple[str, str], str],
) -> None:
    clear_output_dir(output_dir)

    manifest = {
        "description": (
            "Strict paper-screened proof library over the 4028 nontrivial benchmark "
            "statements, matching the 1506-count paper-aligned release."
        ),
        "selection_rules": [
            "statement belongs to the nontrivial compilable benchmark",
            "source sidecar JSON has num_trials >= 0",
            "source sidecar JSON has nonempty lemma_proof",
            "selected proof has num_trials <= 2",
            "reject proof text containing sorry, admit, or sorryAx",
            "after comment stripping, reject top-level axiom/constant/opaque declarations",
        ],
        "num_proofs": len(selected),
        "model_priority": [model for model, _ in MODEL_SOURCES],
        "model_counts": dict(Counter(rec.model for rec in selected)),
        "proofs": {},
    }

    for rec in selected:
        canonical_rel = canonical_rel_map[(rec.domain, rec.rel)]
        dest = output_dir / canonical_rel
        dest.parent.mkdir(parents=True, exist_ok=True)
        text = rec.proof_text
        if not text.endswith("\n"):
            text += "\n"
        dest.write_text(text, encoding="utf-8")
        manifest["proofs"][canonical_rel] = {
            "model": rec.model,
            "num_trials": rec.num_trials,
            "source_json": rec.json_path.relative_to(source_batches_dir.parent).as_posix(),
        }

    (output_dir / "_manifest.json").write_text(
        json.dumps(manifest, indent=2, sort_keys=True) + "\n",
        encoding="utf-8",
    )


def main() -> None:
    args = parse_args()
    nontrivial = load_nontrivial_sets(args.source_batches_dir)
    records = collect_records(args.source_batches_dir, nontrivial)
    canonical_rel_map = build_canonical_rel_map(nontrivial, args.benchmark_dir)
    selected = choose_release(records, max_trial=2)
    write_release(selected, args.output_dir, args.source_batches_dir, canonical_rel_map)
    print(f"built {len(selected)} screened proofs at {args.output_dir}")


if __name__ == "__main__":
    main()
