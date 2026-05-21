# MathlibLemma

This folder accompanies **MathlibLemma**, based on the paper *MathlibLemma: Folklore Lemma Generation and Benchmark for Formal Mathematics*.

The paper introduces **automated folklore mining**: discovering, filtering, formalizing, and proving missing intermediate results that mathematicians routinely use but that are not always available in Mathlib in a reusable form. In the paper’s framing, MathlibLemma is both:

- a **library-expansion pipeline**
- a **benchmark** of non-trivial type-checked Lean statements

According to the paper abstract, the project produces:

- a verified folklore-lemma library
- `1506` Lean-checked proofs that pass a proof-bypass screen
- a benchmark of `4028` non-trivial type-checked Lean statements

Reference:

- arXiv: https://arxiv.org/abs/2602.02561
- DOI: https://doi.org/10.48550/arXiv.2602.02561

## Overview

This repository snapshot follows the same high-level structure as the paper:

1. the **MathlibLemma framework**, organized around the Discovery, Judge, Formalizer, and Prover modules
2. the **benchmark and proof artifacts**, stratified into the paper’s three domains: `Foundational`, `Applied`, and `Abstract`

Later follow-up materials are separated into appendix-style supplementary folders.

## Repository Layout

- `MathlibLemma/`
  the main aggregated benchmark/result view
- `source_batches/`
  the three source batch trees, labeled `Foundational`, `Applied`, and `Abstract` to match the paper taxonomy
- `main_pipeline/`
  the main pipeline code corresponding to the core benchmark/library-construction workflow
- `supplementary_experiments/`
  appendix-style follow-up materials, including the explicit-necessary-conditions ablation and the held-out residual provability check

## Environment Setup

To reproduce the pipeline rather than only inspect the released artifacts, readers will typically want the code under:

- `main_pipeline/`
- `supplementary_experiments/supplementary_pipeline/`

At a high level, the local environment expects:

- Python `>=3.13`
- `uv` for Python environment management
- Lean 4 via `elan`
- the auxiliary repositories/submodules used by the pipeline, notably `kimina-lean-server`, `repl`, and `mathlib4-lemma`

The repository includes the main setup scripts under `main_pipeline/`:

- `main_pipeline/init.sh`
- `main_pipeline/elan-init.sh`
- `main_pipeline/start_vllm.sh`

See [main_pipeline/README.md](main_pipeline/README.md) for a more concrete setup outline and notes on how these scripts are intended to be invoked.

## Pipeline

At the paper level, the framework is modular rather than monolithic. The four modules are:

1. **Discovery Module**
   generates candidate folklore lemmas from Mathlib seed files
2. **Judge Module**
   filters candidates semantically using LLM-as-a-judge
3. **Formalizer Module**
   repairs syntax/type issues until statements become Lean-compilable
4. **Prover Module**
   attempts Lean-checked proofs and applies the proof-bypass filter

In the code layout under `main_pipeline/lemma-agent/`, these stages are reflected by the main script families:

- discovery and candidate generation:
  `generate_and_split.py`, `create_jobs.py`
- repair and compilation:
  `correct_from_split.py`, `compilable_from_correct.py`
- proving and verification:
  `prove_compilable_files.py`, `prove_statements.py`, `proved_from_compilable.py`, `check_aesop.py`

Some paper-level stage boundaries are implemented across several scripts rather than as one file per module.

## Main Results

The main result view lives under:

- `MathlibLemma/`

This aggregated view is organized as:

- `Benchmark/`
  the non-trivial compilable benchmark statements, stratified into `Foundational`, `Applied`, and `Abstract`
- `Proved/ByModel/`
  solved statements grouped by model
- `Proved/ProofLibrary/`
  the screened proof library

The benchmark size matches the paper-scale benchmark:

- `4028` non-trivial compilable Lean statements
- `1506` screened proofs in `Proved/ProofLibrary/`

## Supplementary Experiments

The supplementary folders are named to match the paper’s appendix-style follow-ups:

- `explicit_necessary_conditions_ablation/`
  materials for the Appendix F prompt ablation, centered on the seed-0 two-topic explicit-conditions versus original-prompt comparison
- `held_out_residual_provability_check/`
  materials related to the held-out residual provability check described in Appendix D
- `analyses/`
  additional analysis artifacts kept for traceability
