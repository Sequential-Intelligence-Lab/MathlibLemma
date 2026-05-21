import Mathlib

theorem taylorWithinEval_poly_exact
    (p : PolynomialModule ℝ E) (n : ℕ) (x₀ x : ℝ) :
    taylorWithinEval (PolynomialModule.eval · p) n univ x₀ x =
      PolynomialModule.eval x p := by
  sorry
