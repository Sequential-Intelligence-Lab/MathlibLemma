import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 7. LipschitzWith.of_hasFDeriv_bound for finite-dimensional spaces using operator norm bound
lemma LipschitzWith.of_fderiv_bound_finiteDimensional
    {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ E]
    {f : E → F} {C : ℝ≥0}
    (hC : ∀ x, ‖fderiv ℝ f x‖ ≤ C)
    (hf : Differentiable ℝ f) :
    LipschitzWith C f := by
  sorry
