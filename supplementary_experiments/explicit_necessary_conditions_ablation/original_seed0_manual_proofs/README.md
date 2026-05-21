# Consolidated Manual Proofs For Existing Seed-0 Outputs

This directory is a consolidated view of the manual proofs over the selected original seed-0 comparison set.

The proved `.lean` files are presented directly in topic-organized form, while the small batch-level execution summaries used during manual proving have been moved into `diagnostics/`.

## Contents

- `Data/Fintype/Basic/`
- `Data/Matrix/Diagonal/`
- `diagnostics/`
  batch-level proving summaries from the internal manual-proof workflow

This consolidated view contains `123` proved `.lean` files:

- `55` under `Data/Fintype/Basic/`
- `68` under `Data/Matrix/Diagonal/`

The top-level [_summary.json](_summary.json) is preserved as the main summary. It records that:

- `31` files were reused from the already-compilable manual-proof set
- `92` files were additionally proved for this comparison set
