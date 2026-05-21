import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 84. Weak differentiability of Lipschitz scalar function with L∞ gradient
lemma LipschitzWith.sobolev_W1infty
    {E : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    [MeasurableSpace E] [BorelSpace E] [IsAddHaarMeasure (Measure.addHaar E)]
    {f : E → ℝ} {C : ℝ≥0} (hf : LipschitzWith C f) :
    Measure.sobolevSpace 1 (∞ : ℝ) (Measure.addHaar E) := by
  sorry
