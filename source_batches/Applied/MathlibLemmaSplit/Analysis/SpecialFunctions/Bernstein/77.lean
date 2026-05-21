import Mathlib

-- 78. A lemma about summability of errors in Bernstein approximations for Lipschitz functions
lemma bernsteinApproximation_error_summable
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (f : C(I, E))
    (L : ℝ) (hL : 0 ≤ L)
    (hfLip : ∀ x y, ‖f x - f y‖ ≤ L * dist x y) :
    Summable (fun n => ‖bernsteinApproximation n f - f‖) := by
  sorry
