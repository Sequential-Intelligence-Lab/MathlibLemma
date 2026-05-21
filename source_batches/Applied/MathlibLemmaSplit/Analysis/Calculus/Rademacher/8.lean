import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 9. Fubini variant of ae_lineDifferentiableAt for product measures
lemma LipschitzWith.ae_lineDifferentiableAt_prod
    {E₁ E₂ F : Type*}
    [NormedAddCommGroup E₁] [NormedSpace ℝ E₁]
    [NormedAddCommGroup E₂] [NormedSpace ℝ E₂]
    [NormedAddCommGroup F] [NormedSpace ℝ F]
    [MeasurableSpace E₁] [BorelSpace E₁]
    [MeasurableSpace E₂] [BorelSpace E₂]
    [IsAddHaarMeasure (Measure.addHaar E₁)]
    [IsAddHaarMeasure (Measure.addHaar E₂)]
    {C : ℝ≥0} {f : E₁ × E₂ → F}
    (hf : LipschitzWith C f) (v : E₁ × E₂) :
    ∀ᵐ p ∂(Measure.addHaar E₁ × Measure.addHaar E₂),
      LineDifferentiableAt ℝ f p v := by
  sorry
