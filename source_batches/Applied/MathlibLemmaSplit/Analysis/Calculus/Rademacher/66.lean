import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 67. LipschitzOnWith and almost everywhere differentiability with respect to surface measure
lemma LipschitzOnWith.ae_differentiable_surface
    {E : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    [MeasurableSpace E] [BorelSpace E]
    (s : Set E) (μs : Measure s)
    {f : E → ℝ} {C : ℝ≥0} (hf : LipschitzOnWith C f s) :
    ∀ᵐ x ∂μs, DifferentiableWithinAt ℝ f s x := by
  sorry
