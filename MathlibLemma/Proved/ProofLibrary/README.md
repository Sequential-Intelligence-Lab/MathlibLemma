# ProofLibrary

This directory contains the screened proof library for the main `4028`-statement benchmark.

The release keeps one proof per retained benchmark statement and applies the same practical rules as the project's original strict screening pass:

- the statement must belong to the nontrivial compilable benchmark
- the source sidecar JSON must contain a nonempty `lemma_proof`
- the selected proof must have `num_trials <= 2`
- the proof text must not contain `sorry`, `admit`, or `sorryAx`
- after comment stripping, the proof text must not introduce top-level `axiom`, `constant`, or `opaque` declarations

In this repository:

- `Benchmark/` contains `4028` non-trivial compilable Lean statements
- this directory contains `1506` benchmark-aligned proofs

The build script is:

- [build_paper_screened_union.py](../../../main_pipeline/lemma-agent/build_paper_screened_union.py)

It chooses the retained proof under the current public model priority:

- `GPT`
- `GPTReasoning`
- `Goedel`
- `Kimina`
- `DeepSeek32B`
- `DeepSeek70B`
- `Qwen`

The file [_manifest.json](_manifest.json) records the selected source model and sidecar JSON for each retained proof.
