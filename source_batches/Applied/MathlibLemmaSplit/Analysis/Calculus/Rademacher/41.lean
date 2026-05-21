import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 42. Measurability of map x ↦ fderiv ℝ f x for Lipschitz scalar function
lemma LipschitzWith.measurable_fderiv
    {E : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    [MeasurableSpace E] [BorelSpace E]
    {f : E → ℝ} {C : ℝ≥0}
    (hf : LipschitzWith C f) :
    Measurable (fun x => fderiv ℝ f x) := by
  sorry
