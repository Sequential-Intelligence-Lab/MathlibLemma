import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 68. Composition of LipschitzWith with C¹ diffeomorphism preserves a.e. differentiability
lemma ae_differentiable_comp_diffeomorph
    {E F G : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]
    [NormedAddCommGroup G] [NormedSpace ℝ G] [FiniteDimensional ℝ G]
    [MeasurableSpace E] [BorelSpace E] [IsAddHaarMeasure (Measure.addHaar E)]
    {f : E → F} {g : F → G} {C : ℝ≥0}
    (hf : LipschitzWith C f)
    (hg : ∀ x, HasFDerivAt g (fderiv ℝ g x) x) :
    ∀ᵐ x ∂(Measure.addHaar E), DifferentiableAt ℝ (g ∘ f) x := by
  sorry
