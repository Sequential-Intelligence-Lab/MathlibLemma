import Mathlib

theorem taylorWithinEval_eq_taylor_within_apply (f : ℝ → E) (n : ℕ)
    (s : Set ℝ) (x₀ x : ℝ) :
    taylorWithinEval f n s x₀ x =
      taylor_within_apply f n s x₀ x := by
  sorry
