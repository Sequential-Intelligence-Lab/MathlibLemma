import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 27. Measurability of set where directional derivative exists for a fixed direction
lemma measurableSet_lineDifferentiableAt_single_dir
    {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [MeasurableSpace E] [BorelSpace E]
    [NormedAddCommGroup F] [NormedSpace ℝ F]
    {f : E → F} {v : E} :
    MeasurableSet {x | LineDifferentiableAt ℝ f x v} := by
  sorry
