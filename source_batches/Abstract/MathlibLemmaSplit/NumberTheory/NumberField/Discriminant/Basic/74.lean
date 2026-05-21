import Mathlib

/-- A lemma asserting that for large enough degree `n`, the Hermite lower bound on the
discriminant exceeds `n^n`. -/
lemma hermite_lower_bound_ge_pow_self (n : ℕ) (hn : 10 ≤ n) :
    (n : ℝ) ^ (2 * n)
      / ((4 / Real.pi) ^ (2 * n) * (n.factorial : ℝ) ^ 2)
      ≥ (n : ℝ) ^ n := by
  sorry
