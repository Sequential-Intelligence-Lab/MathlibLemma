import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 82. Measurability of directionwise line derivative for Lipschitz scalar function
lemma measurable_lineDeriv_in_direction
    {E : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    [MeasurableSpace E] [BorelSpace E]
    {f : E → ℝ} {C : ℝ≥0}
    (hf : LipschitzWith C f)
    (v : E) :
    Measurable fun x => lineDeriv ℝ f x v := by
  sorry
