import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 64. Differentiability along almost every radial direction for Lipschitz scalar function
lemma LipschitzWith.ae_lineDifferentiableAt_radial
    {E : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    [MeasurableSpace E] [BorelSpace E] [IsAddHaarMeasure (Measure.addHaar E)]
    {f : E → ℝ} {C : ℝ≥0} (hf : LipschitzWith C f) (x : E) :
    (Measure.sphere (0 : E) 1).ae (fun v =>
      LineDifferentiableAt ℝ f x v) := by
  sorry
