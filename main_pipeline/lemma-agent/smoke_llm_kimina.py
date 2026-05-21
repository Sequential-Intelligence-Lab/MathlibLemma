import argparse
import os

from kimina_client import KiminaClient

from prove_statements import build_llm, extract_lean_code


DEFAULT_PROMPT = """Return Lean 4 code only, with no markdown fences and no explanation.
Write a minimal file that compiles in mathlib:

import Mathlib

example : 1 = 1 := by
  rfl
"""

def main() -> None:
    parser = argparse.ArgumentParser(
        description="Smoke test the local vLLM endpoint and Kimina Lean server together."
    )
    parser.add_argument(
        "--prompt",
        default=DEFAULT_PROMPT,
        help="Prompt sent to the LLM. It should ask for Lean code only.",
    )
    parser.add_argument(
        "--timeout",
        type=int,
        default=60,
        help="Kimina timeout in seconds.",
    )
    args = parser.parse_args()

    llm = build_llm()
    lean_client = KiminaClient(api_url=os.environ.get("KIMINA_URL", "http://localhost:8000"))

    llm_output = llm.generate(args.prompt)
    lean_code = extract_lean_code(llm_output)

    print("=== Raw LLM Output ===")
    print(llm_output)
    print()
    print("=== Lean Sent To Kimina ===")
    print(lean_code)
    print()
    print("=== Kimina Response ===")
    print(lean_client.check([lean_code], timeout=args.timeout))


if __name__ == "__main__":
    main()
