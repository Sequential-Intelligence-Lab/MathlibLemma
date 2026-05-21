import argparse
import csv
import hashlib
import json
import random
import re
from collections import Counter
from pathlib import Path


DECL_RE = re.compile(r"(?m)^\s*(?:lemma|theorem)\s+([A-Za-z0-9_'.]+)")
IMPORT_RE = re.compile(r"(?m)^\s*import\s+([^\n]+)$")
QUALIFIED_IDENT_RE = re.compile(r"[A-Z][A-Za-z0-9_']*(?:\.[A-Za-z0-9_']+)+")
CAPITALIZED_IDENT_RE = re.compile(r"\b[A-Z][A-Za-z0-9_']*\b")
NAMESPACE_SECTION_RE = re.compile(
    r"(?m)^\s*(?:namespace|section|noncomputable\s+section|end)\b"
)

EXCLUDED_CAPITALIZED = {
    "Type",
    "Prop",
    "Sort",
    "The",
    "A",
    "An",
    "If",
    "Then",
    "For",
    "In",
    "Of",
    "By",
}


def file_text(path: Path) -> str:
    return path.read_text(encoding="utf-8")


def tokenize_identifier(name: str) -> list[str]:
    parts: list[str] = []
    for piece in name.split("."):
        snake_parts = [p for p in piece.split("_") if p]
        for snake in snake_parts:
            chunks = re.findall(r"[A-Z]+(?=[A-Z][a-z]|[0-9]|$)|[A-Z]?[a-z]+|[0-9]+", snake)
            if chunks:
                parts.extend(chunk.lower() for chunk in chunks)
            else:
                parts.append(snake.lower())
    return parts


def jaccard(a: set[str], b: set[str]) -> float:
    if not a and not b:
        return 1.0
    if not a or not b:
        return 0.0
    return len(a & b) / len(a | b)


def cosine_counter(a: Counter[str], b: Counter[str]) -> float:
    if not a or not b:
        return 0.0
    shared = set(a) & set(b)
    dot = sum(a[k] * b[k] for k in shared)
    norm_a = sum(v * v for v in a.values()) ** 0.5
    norm_b = sum(v * v for v in b.values()) ** 0.5
    if norm_a == 0 or norm_b == 0:
        return 0.0
    return dot / (norm_a * norm_b)


def char3_counter(text: str) -> Counter[str]:
    normalized = re.sub(r"\s+", "", text.lower())
    if len(normalized) < 3:
        return Counter([normalized]) if normalized else Counter()
    return Counter(normalized[i : i + 3] for i in range(len(normalized) - 2))


def extract_decl_names(text: str) -> list[str]:
    return DECL_RE.findall(text)


def extract_first_decl_name(text: str) -> str | None:
    match = DECL_RE.search(text)
    return match.group(1) if match else None


def extract_qualified_namespaces(text: str) -> set[str]:
    namespaces: set[str] = set()
    for qualified in QUALIFIED_IDENT_RE.findall(text):
        pieces = qualified.split(".")
        for idx in range(1, len(pieces)):
            namespaces.add(".".join(pieces[:idx]))
    return namespaces


def extract_capitalized_identifiers(text: str) -> set[str]:
    result: set[str] = set()
    for ident in CAPITALIZED_IDENT_RE.findall(text):
        if ident in EXCLUDED_CAPITALIZED:
            continue
        result.add(ident)
    return result


def best_name_similarity(candidate_name: str | None, seed_decl_names: list[str]) -> dict[str, float | str | None]:
    if not candidate_name or not seed_decl_names:
        return {"best_seed_decl": None, "token_jaccard": 0.0, "char3_cosine": 0.0}
    cand_tokens = set(tokenize_identifier(candidate_name))
    cand_char3 = char3_counter(candidate_name)
    best_decl = None
    best_token = -1.0
    best_char3 = -1.0
    best_joint = -1.0
    for decl in seed_decl_names:
        token = jaccard(cand_tokens, set(tokenize_identifier(decl)))
        char3 = cosine_counter(cand_char3, char3_counter(decl))
        joint = (token + char3) / 2
        if joint > best_joint:
            best_joint = joint
            best_decl = decl
            best_token = token
            best_char3 = char3
    return {
        "best_seed_decl": best_decl,
        "token_jaccard": best_token,
        "char3_cosine": best_char3,
    }


def infer_topic_from_file(root: Path, file_path: Path) -> str | None:
    rel_parts = file_path.relative_to(root).parts
    if len(rel_parts) < 2:
        return None
    topic_parts = list(rel_parts[:-1])
    topic_parts[-1] = f"{topic_parts[-1]}.lean"
    return "/".join(topic_parts)


def count_imports(text: str) -> list[str]:
    return IMPORT_RE.findall(text)


def no_new_import(text: str) -> bool:
    imports = [line.strip() for line in count_imports(text)]
    return imports == ["Mathlib"]


def insertion_ready(text: str) -> bool:
    if NAMESPACE_SECTION_RE.search(text):
        return False
    decls = extract_decl_names(text)
    return len(decls) == 1


def summarize(values: list[float]) -> dict[str, float | int]:
    if not values:
        return {"count": 0, "mean": 0.0, "median": 0.0}
    ordered = sorted(values)
    n = len(ordered)
    median = ordered[n // 2] if n % 2 else (ordered[n // 2 - 1] + ordered[n // 2]) / 2
    return {"count": n, "mean": sum(ordered) / n, "median": median}


def load_stage_dir(batch_root: Path, stage: str) -> Path:
    def has_lean_files(path: Path) -> bool:
        return path.exists() and any(path.rglob("*.lean"))

    if stage == "split":
        return batch_root / "MathlibLemmaSplit"
    if stage == "correct":
        return batch_root / "MathlibLemmaCorrect"
    if stage == "compilable":
        for name in ["MathlibLemmaCompilable", "MathlibLemmaCompilableCompleteConditions"]:
            candidate = batch_root / name
            if has_lean_files(candidate):
                return candidate
        for child in sorted(batch_root.glob("MathlibLemmaCompilableCompleteConditions*")):
            if child.is_dir() and has_lean_files(child):
                return child
        for child in sorted(batch_root.glob("MathlibLemmaCompilable*")):
            if child.is_dir() and has_lean_files(child):
                return child
        return batch_root / "MathlibLemmaCompilableCompleteConditions"
    if stage == "proved":
        for name in ["MathlibLemmaProvedGPT51", "MathlibLemmaProvedGPT"]:
            candidate = batch_root / name
            if has_lean_files(candidate):
                return candidate
        for child in sorted(batch_root.glob("MathlibLemmaProved*")):
            if child.is_dir() and has_lean_files(child):
                return child
        return batch_root / "MathlibLemmaProvedGPT51"
    raise ValueError(f"Unsupported stage: {stage}")


def build_seed_index(mathlib_root: Path, topics: set[str]) -> dict[str, dict[str, object]]:
    index: dict[str, dict[str, object]] = {}
    for topic in sorted(topics):
        path = mathlib_root / topic
        if not path.exists():
            continue
        text = file_text(path)
        index[topic] = {
            "path": path,
            "decl_names": extract_decl_names(text),
            "qualified_namespaces": extract_qualified_namespaces(text),
            "capitalized_identifiers": extract_capitalized_identifiers(text),
        }
    return index


def analyze_variant(name: str, root: Path, stage: str, mathlib_root: Path) -> dict[str, object]:
    stage_dir = load_stage_dir(root, stage)
    files = sorted(p for p in stage_dir.rglob("*.lean") if p.name != "_summary.json")
    topics = {topic for p in files if (topic := infer_topic_from_file(stage_dir, p))}
    seed_index = build_seed_index(mathlib_root, topics)

    rows: list[dict[str, object]] = []
    for file_path in files:
        topic = infer_topic_from_file(stage_dir, file_path)
        if topic is None or topic not in seed_index:
            continue
        text = file_text(file_path)
        seed = seed_index[topic]
        qn = extract_qualified_namespaces(text)
        caps = extract_capitalized_identifiers(text)
        seed_qn = seed["qualified_namespaces"]
        seed_caps = seed["capitalized_identifiers"]
        qn_overlap = qn & seed_qn
        caps_overlap = caps & seed_caps
        qn_external = qn - seed_qn
        caps_external = caps - seed_caps
        rows.append(
            {
                "file": file_path.relative_to(stage_dir).as_posix(),
                "topic": topic,
                "text": text,
                "candidate_name": extract_first_decl_name(text),
                "no_new_import": no_new_import(text),
                "insertion_ready": insertion_ready(text),
                "cross_file_namespace_bridge": bool(qn_overlap and qn_external),
                "cross_file_symbol_bridge": bool(caps_overlap and caps_external),
                "namespace_external_ratio": (len(qn_external) / len(qn)) if qn else 0.0,
                "symbol_external_ratio": (len(caps_external) / len(caps)) if caps else 0.0,
                "nearest_existing": best_name_similarity(
                    extract_first_decl_name(text),
                    seed["decl_names"],
                ),
            }
        )

    name_token = [r["nearest_existing"]["token_jaccard"] for r in rows]
    name_char3 = [r["nearest_existing"]["char3_cosine"] for r in rows]
    ns_ext = [r["namespace_external_ratio"] for r in rows]
    sym_ext = [r["symbol_external_ratio"] for r in rows]
    return {
        "variant": name,
        "batch_root": root.as_posix(),
        "stage": stage,
        "num_candidates": len(rows),
        "summary": {
            "cross_file_namespace_bridge_rate": (
                sum(r["cross_file_namespace_bridge"] for r in rows) / len(rows) if rows else 0.0
            ),
            "cross_file_symbol_bridge_rate": (
                sum(r["cross_file_symbol_bridge"] for r in rows) / len(rows) if rows else 0.0
            ),
            "no_new_import_rate": sum(r["no_new_import"] for r in rows) / len(rows) if rows else 0.0,
            "insertion_ready_rate": sum(r["insertion_ready"] for r in rows) / len(rows) if rows else 0.0,
            "nearest_existing_name_token_jaccard": summarize(name_token),
            "nearest_existing_name_char3_cosine": summarize(name_char3),
            "namespace_external_ratio": summarize(ns_ext),
            "symbol_external_ratio": summarize(sym_ext),
        },
        "rows": rows,
    }


def parse_variant_arg(value: str) -> tuple[str, Path]:
    if "=" not in value:
        raise ValueError("--variant must look like name=/abs/or/rel/path")
    name, raw = value.split("=", 1)
    if not name.strip():
        raise ValueError("Variant name cannot be empty")
    return name.strip(), Path(raw).resolve()


def build_review_packet(
    variants: list[dict[str, object]],
    output_csv: Path,
    sample_size: int,
    seed: int,
) -> None:
    if len(variants) != 2:
        return
    rows_by_key: list[dict[str, dict[str, object]]] = []
    keys = None
    for variant in variants:
        mapping = {row["file"]: row for row in variant["rows"]}
        rows_by_key.append(mapping)
        keys = set(mapping) if keys is None else keys & set(mapping)
    assert keys is not None
    shared = sorted(keys)
    rng = random.Random(seed)
    if sample_size < len(shared):
        shared = rng.sample(shared, sample_size)

    output_csv.parent.mkdir(parents=True, exist_ok=True)
    key_rows: list[dict[str, str]] = []
    with output_csv.open("w", newline="", encoding="utf-8") as handle:
        writer = csv.DictWriter(
            handle,
            fieldnames=[
                "item_id",
                "file",
                "topic",
                "candidate_a_id",
                "candidate_a_text",
                "candidate_b_id",
                "candidate_b_text",
                "preferred_id",
                "library_worthy_id",
                "pr_candidate_id",
                "notes",
            ],
        )
        writer.writeheader()
        for file_key in shared:
            first, second = [variant["rows"][[row["file"] for row in variant["rows"]].index(file_key)] for variant in variants]
            order = [("A", variants[0]["variant"], first["text"]), ("B", variants[1]["variant"], second["text"])]
            rng.shuffle(order)
            key_digest = hashlib.sha1(file_key.encode("utf-8")).hexdigest()[:12]
            a_id = f"{key_digest}_A"
            b_id = f"{key_digest}_B"
            writer.writerow(
                {
                    "item_id": key_digest,
                    "file": file_key,
                    "topic": first["topic"],
                    "candidate_a_id": a_id,
                    "candidate_a_text": order[0][2],
                    "candidate_b_id": b_id,
                    "candidate_b_text": order[1][2],
                    "preferred_id": "",
                    "library_worthy_id": "",
                    "pr_candidate_id": "",
                    "notes": "",
                }
            )
            key_rows.extend(
                [
                    {"item_id": key_digest, "candidate_id": a_id, "variant": order[0][1]},
                    {"item_id": key_digest, "candidate_id": b_id, "variant": order[1][1]},
                ]
            )
    key_path = output_csv.with_suffix(output_csv.suffix + ".key.json")
    key_path.write_text(json.dumps(key_rows, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(
        description="Compare two or more prompt-ablation batch roots on structural metrics."
    )
    parser.add_argument(
        "--variant",
        action="append",
        required=True,
        help="Variant declaration like folklore=/path/to/batch or generic=/path/to/batch",
    )
    parser.add_argument(
        "--mathlib-root",
        default="mathlib4-lemma/.lake/packages/mathlib/Mathlib",
    )
    parser.add_argument(
        "--stage",
        default="compilable",
        choices=["split", "correct", "compilable", "proved"],
    )
    parser.add_argument("--output", default=None)
    parser.add_argument("--review-packet-csv", default=None)
    parser.add_argument("--review-sample-size", type=int, default=30)
    parser.add_argument("--seed", type=int, default=0)
    return parser.parse_args()


def main() -> None:
    args = parse_args()
    mathlib_root = Path(args.mathlib_root).resolve()
    variants = []
    for raw in args.variant:
        name, root = parse_variant_arg(raw)
        variants.append(analyze_variant(name, root, args.stage, mathlib_root))

    report = {
        "mathlib_root": mathlib_root.as_posix(),
        "stage": args.stage,
        "variants": [
            {
                "variant": variant["variant"],
                "batch_root": variant["batch_root"],
                "num_candidates": variant["num_candidates"],
                "summary": variant["summary"],
            }
            for variant in variants
        ],
    }
    rendered = json.dumps(report, indent=2, ensure_ascii=False)
    if args.output:
        output = Path(args.output).resolve()
        output.parent.mkdir(parents=True, exist_ok=True)
        output.write_text(rendered + "\n", encoding="utf-8")
    print(rendered)

    if args.review_packet_csv:
        build_review_packet(
            variants=variants,
            output_csv=Path(args.review_packet_csv).resolve(),
            sample_size=args.review_sample_size,
            seed=args.seed,
        )


if __name__ == "__main__":
    main()
