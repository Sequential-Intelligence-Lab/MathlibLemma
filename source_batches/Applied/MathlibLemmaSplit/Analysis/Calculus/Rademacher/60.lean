import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 61. Lipschitz scalar function is differentiable almost everywhere w.r.t. any σ-finite measure 
lemma LipschitzWith.ae_differentiableAt_sigmaFinite
    {E : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    [MeasurableSpace E] [BorelSpace E]
    {μ : Measure E} [SigmaFinite μ]
    {f : E → ℝ} {C : ℝ≥0}
    (hf : LipschitzWith C f) :
    ∀ᵐ x ∂μ, DifferentiableAt ℝ f x := by
  sorry
