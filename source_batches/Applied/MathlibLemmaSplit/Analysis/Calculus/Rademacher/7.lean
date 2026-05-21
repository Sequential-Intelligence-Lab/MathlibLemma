import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 8. Rademacher-style variant: LipschitzWith into a Banach space over ℝ is Fréchet-differentiable a.e.
lemma LipschitzWith.ae_hasFDerivAt_Banach
    {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]
    [MeasurableSpace E] [BorelSpace E]
    [IsAddHaarMeasure (Measure.addHaar E)]
    {C : ℝ≥0} {f : E → F} :
    LipschitzWith C f →
    ∀ᵐ x ∂(Measure.addHaar E), ∃ L : E →L[ℝ] F, HasFDerivAt f L x := by
  sorry
