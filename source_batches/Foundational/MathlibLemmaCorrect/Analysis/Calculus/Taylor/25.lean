import Mathlib

theorem taylorWithinEval_eq_taylorWithin_eval
    (f : ℝ → E) (n : ℕ) (s : Set ℝ) (x₀ x : ℝ) :
    taylorWithinEval f n s x₀ x =
      PolynomialModule.eval x (taylorWithin f n s x₀) := by
  sorry
