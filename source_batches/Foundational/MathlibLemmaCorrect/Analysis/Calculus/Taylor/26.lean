import Mathlib

theorem taylorWithinEval_polynomialLike
    (f : ℝ → E) (n : ℕ) (s : Set ℝ) (x₀ x : ℝ) :
    taylorWithinEval f n s x₀ x =
      ∑ k in Finset.range (n + 1),
        (Polynomial.eval x (Polynomial.X - Polynomial.C x₀) ^ k) •
          taylorCoeffWithin f k s x₀ := by
  sorry
