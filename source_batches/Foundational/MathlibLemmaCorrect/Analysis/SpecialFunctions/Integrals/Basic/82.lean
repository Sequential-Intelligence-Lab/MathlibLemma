import Mathlib

lemma integral_polynomial (a b : ℝ) (p : Polynomial ℝ) :
    ∫ x in a..b, p.eval x =
      (p.antiderivative.eval b - p.antiderivative.eval a) := by
  sorry
