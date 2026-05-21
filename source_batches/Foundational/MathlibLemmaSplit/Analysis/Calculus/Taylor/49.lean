import Mathlib

theorem taylorWithinEval_eq_f_minus_remainder
    (f : ℝ → E) (n : ℕ) (s : Set ℝ) (x₀ x : ℝ) :
    taylorWithinEval f n s x₀ x =
      f x - (f x - taylorWithinEval f n s x₀ x) := by
  sorry
