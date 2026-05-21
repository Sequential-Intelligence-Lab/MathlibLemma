# Main Pipeline

This folder contains the main pipeline code for the core MathlibLemma workflow behind the benchmark and verified library.

The supplementary experiment code has been separated to:

- `../supplementary_experiments/supplementary_pipeline/`

## Role In The Project

At the paper level, MathlibLemma is a four-module framework:

1. Discovery Module
2. Judge Module
3. Formalizer Module
4. Prover Module

This folder keeps the mainline code corresponding to that core workflow.

## Main Script Groups

- discovery and candidate generation
  - `generate_and_split.py`
  - `create_jobs.py`
- repair and compilation
  - `correct_from_split.py`
  - `compilable_from_correct.py`
- proving and checking
  - `prove_compilable_files.py`
  - `prove_statements.py`
  - `proved_from_compilable.py`
  - `check_aesop.py`
- support and analysis
  - `analyze_seed_conditioning.py`
  - `smoke_llm_kimina.py`

## Included Supporting Files

- `pyproject.toml`
- `uv.lock`
- `init.sh`
- `elan-init.sh`
- `start_vllm.sh`

## Environment Setup

This folder includes the environment files used by the main pipeline, but the pipeline also expects auxiliary repositories such as `kimina-lean-server`, `repl`, and `mathlib4-lemma`.

### Prerequisites

- Python `>=3.13`
- `uv`
- Git with submodule support
- Lean 4 tooling via `elan`

### Typical Setup Flow

From the repository root:

1. install `elan` if needed
   `sh main_pipeline/elan-init.sh -y`
2. initialize the auxiliary repositories and build the Lean-side dependencies
   `bash main_pipeline/init.sh`
3. activate the Python environment if it was created by `uv sync`
   `source .venv/bin/activate`

Important:

- `main_pipeline/init.sh` is written to be invoked from the repository root, not from inside `main_pipeline/`
- `init.sh` runs `uv sync`, builds `repl`, and runs `lake exe cache get` and `lake build` under `mathlib4-lemma`

### Model Serving

The file `start_vllm.sh` records example `vllm serve` commands for several open-weight prover models used in the project, including Qwen, Goedel, DeepSeek, and Kimina variants.

For closed models such as GPT-5.1, the pipeline instead expects API access through the relevant client configuration.

## Notes

- This directory is meant to match the main benchmark/result story rather than the appendix-style supplementary follow-up experiments.
- Older recovered variants and one-off hardcoded test scripts were intentionally removed to keep the repository focused on the mainline pipeline.
- Local caches and notebooks are excluded.
