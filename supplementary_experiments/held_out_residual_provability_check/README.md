# Held-Out Residual Provability Check

This directory corresponds to the held-out residual provability follow-up described in Appendix D.

At the paper level, this follow-up asks whether model-unsolved but compilable benchmark statements are still mathematically provable by expert formalizers on unseen seed files. The full paper-level audit spans five held-out seed files. This folder preserves the Gershgorin-centered slice and related selection artifacts from that follow-up.

## Contents

- `selected_seed_topics/`
  the held-out seed topic preserved here
- `discovery_candidates/`
  raw generated candidates for the held-out slice
- `split_candidates/`
  one-lemma-per-file splits
- `repaired_statements/`
  repaired statements for the held-out slice
- `compilable_statements/`
  Lean-compilable outputs
- `proved_statements_gpt51/`
  kept proving outputs for this slice
- `gershgorin_selection/`
  selected compilable subsets, including both the full preserved set and a `sample20` subset

## Current Counts

- `88` split candidate files
- `77` repaired statement files
- `53` compilable `.lean` files
- `40` files in `gershgorin_selection/all/`
- `20` files in `gershgorin_selection/sample20/`
