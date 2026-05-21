import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 85. Lipschitz scalar function is differentiable a.e. with respect to any equivalent measure
lemma LipschitzWith.ae_differentiableAt_of_equivMeasure
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    [MeasurableSpace E] [BorelSpace E]
    {μ ν : Measure E} [IsAddHaarMeasure μ]
    (hμν : μ ≪≫ ν) {f : E → ℝ} {C : ℝ≥0}
    (hf : LipschitzWith C f) :
    ∀ᵐ x ∂ν, DifferentiableAt ℝ f x := by
  sorry
