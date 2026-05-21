import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 80. Lipschitz constant for composition is product of pointwise operator norm of derivative bounds
lemma LipschitzWith.of_fderiv_bound_comp
    {E F G : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F]
    [NormedAddCommGroup G] [NormedSpace ℝ G]
    [FiniteDimensional ℝ E]
    {f : E → F} {g : F → G}
    {C₁ C₂ : ℝ≥0}
    (hf : ∀ x, ‖fderiv ℝ f x‖ ≤ C₁)
    (hg : ∀ y, ‖fderiv ℝ g y‖ ≤ C₂)
    (hdf : Differentiable ℝ f) (hdg : Differentiable ℝ g) :
    LipschitzWith (C₁ * C₂) (g ∘ f) := by
  sorry
