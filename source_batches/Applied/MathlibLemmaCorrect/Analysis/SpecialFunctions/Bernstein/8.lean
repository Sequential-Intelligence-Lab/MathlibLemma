import Mathlib

-- 9. Bernstein approximation preserves nonnegativity for real-valued functions
lemma bernsteinApproximation_nonneg
    (f : C(I, ℝ)) (hf : ∀ x, 0 ≤ f x) :
    ∀ n x, 0 ≤ bernsteinApproximation n f x := by
  sorry
