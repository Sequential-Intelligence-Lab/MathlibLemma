import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 99. Preservation of a.e. differentiability of Lipschitz map under uniform convergence
lemma ae_differentiable_limit_of_Lipschitz
    {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F]
    [MeasurableSpace E] [BorelSpace E] [IsAddHaarMeasure (Measure.addHaar E)]
    {fₙ : ℕ → E → F} {f : E → F}
    (hfₙ : ∀ n, ∃ C : ℝ≥0, LipschitzWith C (fₙ n))
    (hconv : TendstoUniformly fₙ f Filter.atTop) :
    ∀ᵐ x ∂(Measure.addHaar E), DifferentiableAt ℝ f x := by
  sorry
