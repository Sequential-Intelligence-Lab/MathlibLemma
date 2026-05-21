import argparse
import json
import math
import random
import re
from collections import Counter
from pathlib import Path


DECL_RE = re.compile(r"(?m)^\s*(?:lemma|theorem)\s+([A-Za-z0-9_'.]+)")
NAMESPACE_RE = re.compile(r"(?m)^\s*namespace\s+([A-Za-z0-9_'.]+)")
OPEN_RE = re.compile(r"(?m)^\s*open\s+([A-Za-z0-9_'. ]+)")
BRACKET_RE = re.compile(r"\[([^\[\]]+)\]")
CLASS_TOKEN_RE = re.compile(r"[A-Z][A-Za-z0-9_'.]*")
IDENT_RE = re.compile(r"[A-Za-z0-9_']+")
QUALIFIED_IDENT_RE = re.compile(r"[A-Z][A-Za-z0-9_']*(?:\.[A-Za-z0-9_']+)+")
CAPITALIZED_IDENT_RE = re.compile(r"\b[A-Z][A-Za-z0-9_']*\b")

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


def normalize_text_tokens(text: str) -> list[str]:
    return [m.group(0).lower() for m in IDENT_RE.finditer(text)]


def extract_decl_names(text: str) -> list[str]:
    return DECL_RE.findall(text)


def extract_first_decl_name(text: str) -> str | None:
    match = DECL_RE.search(text)
    return match.group(1) if match else None


def extract_namespaces(text: str) -> set[str]:
    namespaces = set(NAMESPACE_RE.findall(text))
    for open_line in OPEN_RE.findall(text):
        for part in open_line.split():
            if "." in part or (part and part[0].isupper()):
                namespaces.add(part)
    return namespaces


def extract_qualified_namespaces(text: str) -> set[str]:
    namespaces: set[str] = set()
    for qualified in QUALIFIED_IDENT_RE.findall(text):
        pieces = qualified.split(".")
        for idx in range(1, len(pieces)):
            namespaces.add(".".join(pieces[:idx]))
    return namespaces


def extract_typeclasses(text: str) -> set[str]:
    classes: set[str] = set()
    for content in BRACKET_RE.findall(text):
        stripped = content.strip()
        if not stripped or any(ch in stripped for ch in "≤≥:=,"):
            continue
        matches = CLASS_TOKEN_RE.findall(stripped)
        if matches:
            classes.add(matches[0])
    return classes


def extract_capitalized_identifiers(text: str) -> set[str]:
    result: set[str] = set()
    for ident in CAPITALIZED_IDENT_RE.findall(text):
        if ident in EXCLUDED_CAPITALIZED:
            continue
        result.add(ident)
    return result


def jaccard(a: set[str], b: set[str]) -> float:
    if not a and not b:
        return 1.0
    if not a or not b:
        return 0.0
    return len(a & b) / len(a | b)


def f1_score(pred: set[str], gold: set[str]) -> float:
    if not pred and not gold:
        return 1.0
    if not pred or not gold:
        return 0.0
    tp = len(pred & gold)
    precision = tp / len(pred) if pred else 0.0
    recall = tp / len(gold) if gold else 0.0
    if precision + recall == 0:
        return 0.0
    return 2 * precision * recall / (precision + recall)


def overlap_precision(pred: set[str], gold: set[str]) -> float:
    if not pred:
        return 1.0
    return len(pred & gold) / len(pred)


def overlap_ratio_diff(pred: set[str], gold: set[str]) -> dict[str, float | int]:
    overlap = pred & gold
    external = pred - gold
    return {
        "pred_count": len(pred),
        "overlap_count": len(overlap),
        "external_count": len(external),
        "overlap_ratio": overlap_precision(pred, gold),
        "external_ratio": (len(external) / len(pred)) if pred else 0.0,
        "bridge_indicator": 1 if overlap and external else 0,
    }


def cosine_from_counters(a: Counter[str], b: Counter[str]) -> float:
    if not a or not b:
        return 0.0
    shared = set(a) & set(b)
    dot = sum(a[k] * b[k] for k in shared)
    norm_a = math.sqrt(sum(v * v for v in a.values()))
    norm_b = math.sqrt(sum(v * v for v in b.values()))
    if norm_a == 0 or norm_b == 0:
        return 0.0
    return dot / (norm_a * norm_b)


def char_ngram_counter(text: str, n: int = 3) -> Counter[str]:
    normalized = re.sub(r"\s+", "", text.lower())
    if len(normalized) < n:
        return Counter([normalized]) if normalized else Counter()
    return Counter(normalized[i : i + n] for i in range(len(normalized) - n + 1))


def token_counter(tokens: list[str]) -> Counter[str]:
    return Counter(tokens)


def best_name_similarity(candidate_name: str | None, seed_decl_names: list[str]) -> dict[str, float | str | None]:
    if not candidate_name or not seed_decl_names:
        return {
            "best_seed_decl": None,
            "token_jaccard": 0.0,
            "char3_cosine": 0.0,
        }
    candidate_tokens = set(tokenize_identifier(candidate_name))
    candidate_chargrams = char_ngram_counter(candidate_name)
    best_decl = None
    best_token_jaccard = -1.0
    best_char3_cosine = -1.0
    best_joint = -1.0
    for decl in seed_decl_names:
        decl_tokens = set(tokenize_identifier(decl))
        decl_chargrams = char_ngram_counter(decl)
        token_j = jaccard(candidate_tokens, decl_tokens)
        char_c = cosine_from_counters(candidate_chargrams, decl_chargrams)
        joint = (token_j + char_c) / 2
        if joint > best_joint:
            best_joint = joint
            best_decl = decl
            best_token_jaccard = token_j
            best_char3_cosine = char_c
    return {
        "best_seed_decl": best_decl,
        "token_jaccard": best_token_jaccard,
        "char3_cosine": best_char3_cosine,
    }


def file_text(path: Path) -> str:
    return path.read_text(encoding="utf-8")


def infer_topic_from_candidate(root: Path, file_path: Path) -> str | None:
    try:
        rel_parts = file_path.relative_to(root).parts
    except ValueError:
        rel_parts = ()
    if len(rel_parts) >= 2:
        topic_parts = list(rel_parts[:-1])
        if topic_parts:
            topic_parts[-1] = f"{topic_parts[-1]}.lean"
            return "/".join(topic_parts)

    source_path_file = file_path.with_name("source_path.txt")
    if source_path_file.exists():
        source_path = source_path_file.read_text(encoding="utf-8").strip()
        match = re.search(r"MathlibLemma(?:Compilable|Correct|Split|Proved[^/]*)/(.+)/[^/]+\.lean$", source_path)
        if match:
            topic = match.group(1)
            topic_parts = topic.split("/")
            topic_parts[-1] = f"{topic_parts[-1]}.lean"
            return "/".join(topic_parts)
    return None


def build_topic_index(mathlib_root: Path, topics: list[str]) -> dict[str, dict[str, object]]:
    index: dict[str, dict[str, object]] = {}
    for topic in topics:
        seed_path = mathlib_root / topic
        if not seed_path.exists():
            continue
        text = file_text(seed_path)
        index[topic] = {
            "path": seed_path,
            "text": text,
            "decl_names": extract_decl_names(text),
            "namespaces": extract_namespaces(text),
            "qualified_namespaces": extract_qualified_namespaces(text),
            "typeclasses": extract_typeclasses(text),
            "capitalized_identifiers": extract_capitalized_identifiers(text),
            "token_counter": token_counter(normalize_text_tokens(text)),
        }
    return index


def summarize_numeric(values: list[float]) -> dict[str, float | int]:
    if not values:
        return {"count": 0, "mean": 0.0, "median": 0.0}
    ordered = sorted(values)
    n = len(ordered)
    median = ordered[n // 2] if n % 2 == 1 else (ordered[n // 2 - 1] + ordered[n // 2]) / 2
    return {
        "count": n,
        "mean": sum(ordered) / n,
        "median": median,
    }


def analyze_candidate(
    candidate_path: Path,
    topic: str,
    seed_record: dict[str, object],
    random_topic: str,
    random_seed_record: dict[str, object],
) -> dict[str, object]:
    text = file_text(candidate_path)
    candidate_name = extract_first_decl_name(text)
    candidate_namespaces = extract_namespaces(text)
    candidate_qualified_namespaces = extract_qualified_namespaces(text)
    if candidate_name and "." in candidate_name:
        candidate_namespaces.add(candidate_name.rsplit(".", 1)[0])
        candidate_qualified_namespaces.add(candidate_name.rsplit(".", 1)[0])
    candidate_typeclasses = extract_typeclasses(text)
    candidate_capitalized_identifiers = extract_capitalized_identifiers(text)

    seed_decl_names = seed_record["decl_names"]
    seed_namespaces = seed_record["namespaces"]
    seed_qualified_namespaces = seed_record["qualified_namespaces"]
    seed_typeclasses = seed_record["typeclasses"]
    seed_capitalized_identifiers = seed_record["capitalized_identifiers"]

    random_decl_names = random_seed_record["decl_names"]
    random_namespaces = random_seed_record["namespaces"]
    random_qualified_namespaces = random_seed_record["qualified_namespaces"]
    random_typeclasses = random_seed_record["typeclasses"]
    random_capitalized_identifiers = random_seed_record["capitalized_identifiers"]

    true_name = best_name_similarity(candidate_name, seed_decl_names)
    random_name = best_name_similarity(candidate_name, random_decl_names)

    return {
        "candidate_file": candidate_path.as_posix(),
        "topic": topic,
        "candidate_name": candidate_name,
        "candidate_namespaces": sorted(candidate_namespaces),
        "candidate_qualified_namespaces": sorted(candidate_qualified_namespaces),
        "candidate_typeclasses": sorted(candidate_typeclasses),
        "candidate_capitalized_identifiers": sorted(candidate_capitalized_identifiers),
        "true_seed": {
            "topic": topic,
            "path": str(seed_record["path"]),
            "namespace_jaccard": jaccard(candidate_namespaces, seed_namespaces),
            "namespace_precision": overlap_precision(candidate_namespaces, seed_namespaces),
            "typeclass_f1": f1_score(candidate_typeclasses, seed_typeclasses),
            "typeclass_jaccard": jaccard(candidate_typeclasses, seed_typeclasses),
            "typeclass_precision": overlap_precision(candidate_typeclasses, seed_typeclasses),
            "best_name_similarity": true_name,
            "connective_tissue": {
                "qualified_namespace": overlap_ratio_diff(
                    candidate_qualified_namespaces, seed_qualified_namespaces
                ),
                "capitalized_identifier": overlap_ratio_diff(
                    candidate_capitalized_identifiers, seed_capitalized_identifiers
                ),
            },
        },
        "random_control": {
            "topic": random_topic,
            "path": str(random_seed_record["path"]),
            "namespace_jaccard": jaccard(candidate_namespaces, random_namespaces),
            "namespace_precision": overlap_precision(candidate_namespaces, random_namespaces),
            "typeclass_f1": f1_score(candidate_typeclasses, random_typeclasses),
            "typeclass_jaccard": jaccard(candidate_typeclasses, random_typeclasses),
            "typeclass_precision": overlap_precision(candidate_typeclasses, random_typeclasses),
            "best_name_similarity": random_name,
            "connective_tissue": {
                "qualified_namespace": overlap_ratio_diff(
                    candidate_qualified_namespaces, random_qualified_namespaces
                ),
                "capitalized_identifier": overlap_ratio_diff(
                    candidate_capitalized_identifiers, random_capitalized_identifiers
                ),
            },
        },
    }


def aggregate(results: list[dict[str, object]]) -> dict[str, object]:
    true_namespace = [r["true_seed"]["namespace_jaccard"] for r in results]
    true_namespace_precision = [r["true_seed"]["namespace_precision"] for r in results]
    true_typeclass_f1 = [r["true_seed"]["typeclass_f1"] for r in results]
    true_typeclass_j = [r["true_seed"]["typeclass_jaccard"] for r in results]
    true_typeclass_precision = [r["true_seed"]["typeclass_precision"] for r in results]
    true_name_token = [r["true_seed"]["best_name_similarity"]["token_jaccard"] for r in results]
    true_name_char = [r["true_seed"]["best_name_similarity"]["char3_cosine"] for r in results]
    true_qn_pred_count = [
        r["true_seed"]["connective_tissue"]["qualified_namespace"]["pred_count"] for r in results
    ]
    true_qn_external_count = [
        r["true_seed"]["connective_tissue"]["qualified_namespace"]["external_count"] for r in results
    ]
    true_qn_external_ratio = [
        r["true_seed"]["connective_tissue"]["qualified_namespace"]["external_ratio"] for r in results
    ]
    true_qn_bridge = [
        r["true_seed"]["connective_tissue"]["qualified_namespace"]["bridge_indicator"] for r in results
    ]
    true_cap_pred_count = [
        r["true_seed"]["connective_tissue"]["capitalized_identifier"]["pred_count"] for r in results
    ]
    true_cap_external_count = [
        r["true_seed"]["connective_tissue"]["capitalized_identifier"]["external_count"] for r in results
    ]
    true_cap_external_ratio = [
        r["true_seed"]["connective_tissue"]["capitalized_identifier"]["external_ratio"] for r in results
    ]
    true_cap_bridge = [
        r["true_seed"]["connective_tissue"]["capitalized_identifier"]["bridge_indicator"] for r in results
    ]

    rand_namespace = [r["random_control"]["namespace_jaccard"] for r in results]
    rand_namespace_precision = [r["random_control"]["namespace_precision"] for r in results]
    rand_typeclass_f1 = [r["random_control"]["typeclass_f1"] for r in results]
    rand_typeclass_j = [r["random_control"]["typeclass_jaccard"] for r in results]
    rand_typeclass_precision = [r["random_control"]["typeclass_precision"] for r in results]
    rand_name_token = [r["random_control"]["best_name_similarity"]["token_jaccard"] for r in results]
    rand_name_char = [r["random_control"]["best_name_similarity"]["char3_cosine"] for r in results]
    rand_qn_external_ratio = [
        r["random_control"]["connective_tissue"]["qualified_namespace"]["external_ratio"] for r in results
    ]
    rand_cap_external_ratio = [
        r["random_control"]["connective_tissue"]["capitalized_identifier"]["external_ratio"] for r in results
    ]

    wins = {
        "namespace_jaccard": sum(t > r for t, r in zip(true_namespace, rand_namespace)),
        "namespace_precision": sum(t > r for t, r in zip(true_namespace_precision, rand_namespace_precision)),
        "typeclass_f1": sum(t > r for t, r in zip(true_typeclass_f1, rand_typeclass_f1)),
        "typeclass_jaccard": sum(t > r for t, r in zip(true_typeclass_j, rand_typeclass_j)),
        "typeclass_precision": sum(t > r for t, r in zip(true_typeclass_precision, rand_typeclass_precision)),
        "name_token_jaccard": sum(t > r for t, r in zip(true_name_token, rand_name_token)),
        "name_char3_cosine": sum(t > r for t, r in zip(true_name_char, rand_name_char)),
        "qualified_namespace_external_ratio_lower": sum(
            t < r for t, r in zip(true_qn_external_ratio, rand_qn_external_ratio)
        ),
        "capitalized_identifier_external_ratio_lower": sum(
            t < r for t, r in zip(true_cap_external_ratio, rand_cap_external_ratio)
        ),
    }

    return {
        "num_candidates": len(results),
        "true_seed_summary": {
            "namespace_jaccard": summarize_numeric(true_namespace),
            "namespace_precision": summarize_numeric(true_namespace_precision),
            "typeclass_f1": summarize_numeric(true_typeclass_f1),
            "typeclass_jaccard": summarize_numeric(true_typeclass_j),
            "typeclass_precision": summarize_numeric(true_typeclass_precision),
            "name_token_jaccard": summarize_numeric(true_name_token),
            "name_char3_cosine": summarize_numeric(true_name_char),
            "connective_tissue": {
                "qualified_namespace_pred_count": summarize_numeric(true_qn_pred_count),
                "qualified_namespace_external_count": summarize_numeric(true_qn_external_count),
                "qualified_namespace_external_ratio": summarize_numeric(true_qn_external_ratio),
                "qualified_namespace_bridge_rate": sum(true_qn_bridge) / len(true_qn_bridge)
                if true_qn_bridge
                else 0.0,
                "capitalized_identifier_pred_count": summarize_numeric(true_cap_pred_count),
                "capitalized_identifier_external_count": summarize_numeric(true_cap_external_count),
                "capitalized_identifier_external_ratio": summarize_numeric(true_cap_external_ratio),
                "capitalized_identifier_bridge_rate": sum(true_cap_bridge) / len(true_cap_bridge)
                if true_cap_bridge
                else 0.0,
            },
        },
        "random_control_summary": {
            "namespace_jaccard": summarize_numeric(rand_namespace),
            "namespace_precision": summarize_numeric(rand_namespace_precision),
            "typeclass_f1": summarize_numeric(rand_typeclass_f1),
            "typeclass_jaccard": summarize_numeric(rand_typeclass_j),
            "typeclass_precision": summarize_numeric(rand_typeclass_precision),
            "name_token_jaccard": summarize_numeric(rand_name_token),
            "name_char3_cosine": summarize_numeric(rand_name_char),
            "connective_tissue": {
                "qualified_namespace_external_ratio": summarize_numeric(rand_qn_external_ratio),
                "capitalized_identifier_external_ratio": summarize_numeric(rand_cap_external_ratio),
            },
        },
        "true_seed_beats_random_count": wins,
    }


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(
        description=(
            "Quantify how strongly generated lemma files align with their seed Mathlib topic files "
            "along namespace, typeclass, and declaration-name dimensions."
        )
    )
    parser.add_argument(
        "--candidate-root",
        action="append",
        required=True,
        help=(
            "Root directory containing generated .lean files organized as Topic/Subtopic/.../<idx>.lean. "
            "Pass multiple times to analyze multiple roots together."
        ),
    )
    parser.add_argument(
        "--mathlib-root",
        default="mathlib4-lemma/.lake/packages/mathlib/Mathlib",
        help="Path to the Mathlib source root used as seed files.",
    )
    parser.add_argument(
        "--sample-size",
        type=int,
        default=None,
        help="Optional cap on number of candidate files to analyze.",
    )
    parser.add_argument(
        "--seed",
        type=int,
        default=0,
        help="Random seed for sampling candidates and choosing random-control topics.",
    )
    parser.add_argument(
        "--output",
        default=None,
        help="Optional path to write the full JSON report.",
    )
    parser.add_argument(
        "--include-per-file",
        action="store_true",
        help="Include per-candidate details in the output JSON.",
    )
    return parser.parse_args()


def main() -> None:
    args = parse_args()
    rng = random.Random(args.seed)

    candidate_roots = [Path(root).resolve() for root in args.candidate_root]
    mathlib_root = Path(args.mathlib_root).resolve()

    candidate_files: list[tuple[Path, Path, str]] = []
    topic_set: set[str] = set()
    for root in candidate_roots:
        for file_path in sorted(root.rglob("*.lean")):
            topic = infer_topic_from_candidate(root, file_path)
            if topic is None:
                continue
            candidate_files.append((root, file_path, topic))
            topic_set.add(topic)

    if args.sample_size is not None and args.sample_size < len(candidate_files):
        candidate_files = rng.sample(candidate_files, args.sample_size)

    topic_index = build_topic_index(mathlib_root, sorted(topic_set))
    available_topics = sorted(topic_index)
    if not available_topics:
        raise SystemExit("No seed topics found under the specified Mathlib root.")

    results: list[dict[str, object]] = []
    skipped_missing_seed = 0

    for _, candidate_path, topic in candidate_files:
        seed_record = topic_index.get(topic)
        if seed_record is None:
            skipped_missing_seed += 1
            continue
        random_topics = [t for t in available_topics if t != topic]
        if not random_topics:
            continue
        random_topic = rng.choice(random_topics)
        random_seed_record = topic_index[random_topic]
        results.append(
            analyze_candidate(
                candidate_path=candidate_path,
                topic=topic,
                seed_record=seed_record,
                random_topic=random_topic,
                random_seed_record=random_seed_record,
            )
        )

    report: dict[str, object] = {
        "candidate_roots": [root.as_posix() for root in candidate_roots],
        "mathlib_root": mathlib_root.as_posix(),
        "sample_size": args.sample_size,
        "random_seed": args.seed,
        "num_candidate_files_seen": len(candidate_files),
        "num_candidates_analyzed": len(results),
        "num_candidates_skipped_missing_seed": skipped_missing_seed,
        "aggregate": aggregate(results),
    }
    if args.include_per_file:
        report["per_file"] = results

    rendered = json.dumps(report, indent=2, ensure_ascii=False)
    if args.output:
        output_path = Path(args.output).resolve()
        output_path.parent.mkdir(parents=True, exist_ok=True)
        output_path.write_text(rendered + "\n", encoding="utf-8")
    print(rendered)


if __name__ == "__main__":
    main()
