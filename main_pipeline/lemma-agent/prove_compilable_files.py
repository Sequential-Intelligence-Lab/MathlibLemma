import argparse
import os
import re
from pathlib import Path

from kimina_client import KiminaClient

from components.llm import LLM
from prove_statements import build_llm, extract_lean_code


SORRY_RE = re.compile(r"\bsorry\b")


def build_prompt(file_text: str) -> str:
    return f"""Return Lean 4 code only, with no markdown fences and no explanation.
Preserve the file structure, imports, declarations, and theorem statements.
Replace every `sorry` with a valid Lean proof.
Do not leave any `sorry`, `admit`, or placeholders.

Lean file:
{file_text}
"""


def has_errors(result) -> bool:
    response = getattr(result, "response", None)
    if not response:
        return True
    messages = response.get("messages") or []
    return any(message.get("severity") == "error" for message in messages)


def main() -> None:
    parser = argparse.ArgumentParser(
        description="Try to replace sorrys in Batch*/MathlibLemmaCompilable files with proofs from a local LLM."
    )
    parser.add_argument(
        "--dir",
        required=True,
        help="Directory containing compilable Lean files with sorry placeholders.",
    )
    parser.add_argument(
        "--limit",
        type=int,
        default=10,
        help="Number of .lean files to try.",
    )
    parser.add_argument(
        "--timeout",
        type=int,
        default=60,
        help="Kimina timeout in seconds.",
    )
    parser.add_argument(
        "--max-tokens",
        type=int,
        default=50000,
        help="Maximum completion tokens for the LLM call.",
    )
    args = parser.parse_args()

    # Keep token budget aligned with formalizer setting unless overridden.
    os.environ["LLM_MAX_TOKENS"] = str(args.max_tokens)
    llm: LLM = build_llm()
    lean_client = KiminaClient(api_url=os.environ.get("KIMINA_URL", "http://localhost:8000"))

    files = sorted(Path(args.dir).rglob("*.lean"))[: args.limit]
    print(f"Selected {len(files)} files.")

    passed = 0
    for idx, file_path in enumerate(files, start=1):
        original = file_path.read_text(encoding="utf-8")
        print()
        print(f"=== File {idx} ===")
        print(file_path)

        prompt = build_prompt(original)
        llm_output = llm.generate(prompt)
        lean_code = extract_lean_code(llm_output)

        print("=== Generated Lean (first 40 lines) ===")
        print("\n".join(lean_code.splitlines()[:40]))
        print()

        result = lean_client.check(
            [lean_code], timeout=args.timeout, batch_size=1, max_workers=1, show_progress=False
        ).results[0]

        print("=== Kimina Result ===")
        print(result)

        still_has_sorry = bool(SORRY_RE.search(lean_code))
        if not result.error and not has_errors(result) and not still_has_sorry:
            passed += 1
            print("PASS")
        else:
            if still_has_sorry:
                print("FAIL (still contains sorry)")
            else:
                print("FAIL")

    print()
    print(f"Summary: {passed}/{len(files)} passed.")


if __name__ == "__main__":
    main()
