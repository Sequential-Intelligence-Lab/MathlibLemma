from __future__ import annotations

import json
import re
from dataclasses import dataclass
from pathlib import Path

from components.paths import PROJECT_ROOT


BATCHES = (1, 2, 3)
PASS16_ROOT = PROJECT_ROOT / "experiments/pass16"

COMPILABLE_RE = re.compile(r"/Batch([123])/MathlibLemmaCompilable/(.+\.lean)$")
REMAINING_RE = re.compile(r"/remaining_batch([123])/(.+\.lean)$")


@dataclass(frozen=True)
class BatchStats:
    batch: int
    compilable_total: int
    trivial_total: int
    nontrivial_total: int
    attempted_compilable: int
    solved_compilable: int
    solved_trivial: int
    solved_nontrivial: int

    @property
    def solved_pct(self) -> float:
        if self.nontrivial_total == 0:
            return 0.0
        return 100.0 * self.solved_nontrivial / self.nontrivial_total


def normalize_file(file_name: str) -> tuple[int, Path] | None:
    normalized = file_name.replace("\\", "/")
    for pattern in (COMPILABLE_RE, REMAINING_RE):
        match = pattern.search(normalized)
        if match is not None:
            return int(match.group(1)), Path(match.group(2))
    return None


def load_benchmark_sets() -> dict[int, dict[str, set[Path] | int]]:
    batch_sets: dict[int, dict[str, set[Path] | int]] = {}
    for batch in BATCHES:
        root = PROJECT_ROOT / f"mathlib4-lemma/Batch{batch}/MathlibLemmaCompilable"
        compilable: set[Path] = set()
        trivial: set[Path] = set()
        nontrivial: set[Path] = set()
        for lean_file in root.rglob("*.lean"):
            rel = lean_file.relative_to(root)
            compilable.add(rel)
            if lean_file.with_suffix(".aesop").exists():
                trivial.add(rel)
            else:
                nontrivial.add(rel)
        batch_sets[batch] = {
            "compilable": compilable,
            "trivial": trivial,
            "nontrivial": nontrivial,
        }
    return batch_sets


def iter_jsonl_rows(jsonl_file: Path):
    with jsonl_file.open("r", encoding="utf-8") as handle:
        for line in handle:
            line = line.strip()
            if not line:
                continue
            try:
                yield json.loads(line)
            except json.JSONDecodeError:
                continue


def collect_pass16_attempts() -> tuple[dict[int, set[Path]], dict[int, set[Path]], list[str]]:
    attempted = {batch: set() for batch in BATCHES}
    solved = {batch: set() for batch in BATCHES}
    unmatched: list[str] = []

    for meta_file in PASS16_ROOT.rglob("attempt_*.meta.json"):
        try:
            data = json.loads(meta_file.read_text(encoding="utf-8"))
        except (OSError, json.JSONDecodeError):
            continue
        normalized = normalize_file(data.get("file", ""))
        if normalized is None:
            unmatched.append(str(meta_file))
            continue
        batch, rel = normalized
        attempted[batch].add(rel)
        if data.get("success"):
            solved[batch].add(rel)

    for jsonl_file in PASS16_ROOT.rglob("*.jsonl"):
        for row in iter_jsonl_rows(jsonl_file):
            if "file" not in row:
                continue
            normalized = normalize_file(row["file"])
            if normalized is None:
                continue
            batch, rel = normalized
            attempted[batch].add(rel)
            if row.get("success") is True:
                solved[batch].add(rel)

    return attempted, solved, unmatched


def compute_stats() -> tuple[list[BatchStats], list[str]]:
    benchmark_sets = load_benchmark_sets()
    attempted, solved, unmatched = collect_pass16_attempts()

    rows: list[BatchStats] = []
    for batch in BATCHES:
        compilable = benchmark_sets[batch]["compilable"]
        trivial = benchmark_sets[batch]["trivial"]
        nontrivial = benchmark_sets[batch]["nontrivial"]
        solved_compilable = len(solved[batch] & compilable)
        solved_trivial = len(solved[batch] & trivial)
        solved_nontrivial = len(solved[batch] & nontrivial)
        rows.append(
            BatchStats(
                batch=batch,
                compilable_total=len(compilable),
                trivial_total=len(trivial),
                nontrivial_total=len(nontrivial),
                attempted_compilable=len(attempted[batch] & compilable),
                solved_compilable=solved_compilable,
                solved_trivial=solved_trivial,
                solved_nontrivial=solved_nontrivial,
            )
        )
    return rows, unmatched


def main() -> None:
    rows, unmatched = compute_stats()

    total_compilable = sum(row.compilable_total for row in rows)
    total_trivial = sum(row.trivial_total for row in rows)
    total_nontrivial = sum(row.nontrivial_total for row in rows)
    total_attempted = sum(row.attempted_compilable for row in rows)
    total_solved_compilable = sum(row.solved_compilable for row in rows)
    total_solved_trivial = sum(row.solved_trivial for row in rows)
    total_solved = sum(row.solved_nontrivial for row in rows)
    total_pct = 0.0 if total_nontrivial == 0 else 100.0 * total_solved / total_nontrivial

    print("Pass@16 over nontrivial compilable candidates")
    print("=" * 48)
    for row in rows:
        print(
            f"Batch {row.batch}: "
            f"compilable={row.compilable_total}, "
            f"trivial_filtered={row.trivial_total}, "
            f"nontrivial_total={row.nontrivial_total}, "
            f"attempted={row.attempted_compilable}, "
            f"solved_all={row.solved_compilable}, "
            f"solved_trivial={row.solved_trivial}, "
            f"solved={row.solved_nontrivial}, "
            f"solved_pct={row.solved_pct:.2f}%"
        )

    print("-" * 48)
    print(
        f"Total: compilable={total_compilable}, "
        f"trivial_filtered={total_trivial}, "
        f"nontrivial_total={total_nontrivial}, "
        f"attempted={total_attempted}, "
        f"solved_all={total_solved_compilable}, "
        f"solved_trivial={total_solved_trivial}, "
        f"solved={total_solved}, "
        f"solved_pct={total_pct:.2f}%"
    )

    if unmatched:
        print("-" * 48)
        print(f"Warning: {len(unmatched)} pass16 files could not be normalized.")


if __name__ == "__main__":
    main()
