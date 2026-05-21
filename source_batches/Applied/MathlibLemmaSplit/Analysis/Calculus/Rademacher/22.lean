import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 23. Rademacher theorem with arbitrary equivalent norm on domain
lemma LipschitzWith.ae_differentiableAt_of_equivNorm
    {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F]
    [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E]
    [IsAddHaarMeasure (Measure.addHaar E)]
    (‖·‖' : E → ℝ) [NormedSpace ℝ E] -- fake placeholder for an equivalent norm structure
    {C : ℝ≥0} {f : E → F}
    (hf : LipschitzWith C f) :
    ∀ᵐ x ∂(Measure.addHaar E), DifferentiableAt ℝ f x := by
  sorry
