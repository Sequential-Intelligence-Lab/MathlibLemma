import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 87. Differentiability almost everywhere of Lipschitz function restricted to rectifiable curve
lemma LipschitzWith.ae_differentiable_on_curve
    {E : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    {C : ℝ≥0} {f : E → ℝ} (hf : LipschitzWith C f)
    (γ : ℝ → E) (hγ : LipschitzWith 1 γ) :
    ∀ᵐ t ∂(Measure.real), DifferentiableAt ℝ (fun s => f (γ s)) t := by
  sorry
