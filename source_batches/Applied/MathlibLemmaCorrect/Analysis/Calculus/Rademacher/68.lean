import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 69. Differentiability of pointwise maximum of two Lipschitz scalar functions almost everywhere
lemma ae_differentiableAt_max_of_Lipschitz
    {E : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    [MeasurableSpace E] [BorelSpace E] [IsAddHaarMeasure (Measure.addHaar E)]
    {f g : E → ℝ} {C : ℝ≥0}
    (hf : LipschitzWith C f) (hg : LipschitzWith C g) :
    ∀ᵐ x ∂(Measure.addHaar E), DifferentiableAt ℝ (fun y => max (f y) (g y)) x := by
  sorry
