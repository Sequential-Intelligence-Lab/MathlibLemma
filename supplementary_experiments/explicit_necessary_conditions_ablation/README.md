# Explicit Necessary Conditions Ablation

This folder corresponds to Appendix F, **Prompt Ablation: Explicit Necessary Conditions**.

In the paper-facing version of this follow-up, the core comparison is a seed-0 two-topic pilot contrasting:

- the explicit-conditions outputs for two seed-0 topics
- the corresponding baseline outputs copied from the original prompt/run
- manual follow-up proofs used to compare the two settings

This folder keeps those materials together here as the primary Appendix F artifact.

## What Is Here

- `explicit_conditions_compilable_statements`
  consolidated compilable outputs from the explicit-conditions prompt variant
- `original_seed0_compilable_baseline`
  the baseline seed-0 compilable outputs copied from the original prompt setting
- `explicit_conditions_manual_proofs`
  manual proofs for the explicit-conditions outputs
- `already_compilable_manual_proofs`
  manual proofs for the subset of explicit-conditions outputs that were already compilable
- `already_compilable_reused_proofs`
  reused proof files corresponding to that already-compilable subset
- `original_seed0_manual_proofs`
  manual proofs for the baseline seed-0 comparison set

## Notes

- This folder is the primary paper-aligned Appendix F artifact in the upload.
- For upload readability, internal `run_*` execution chunks were merged away where possible.
