import Mathlib

theorem taylorWithinEval_eq_polynomial_iff
    {f : ℝ → E} {n : ℕ} {s : Set ℝ} {x₀ : ℝ}
    (p : PolynomialModule ℝ E) :
    (∀ x ∈ s, taylorWithinEval f n s x₀ x = PolynomialModule.eval x p) ↔
      ∀ k ≤ n, taylorCoeffWithin f k s x₀ = p.coeff k := by
  sorry
