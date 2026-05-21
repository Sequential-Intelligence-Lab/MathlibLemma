import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 43. Measurability of x ↦ ‖fderiv ℝ f x‖
lemma LipschitzWith.measurable_norm_fderiv
    {E : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    [MeasurableSpace E] [BorelSpace E]
    {f : E → ℝ} {C : ℝ≥0}
    (hf : LipschitzWith C f) :
    Measurable (fun x => ‖fderiv ℝ f x‖) := by
  sorry
