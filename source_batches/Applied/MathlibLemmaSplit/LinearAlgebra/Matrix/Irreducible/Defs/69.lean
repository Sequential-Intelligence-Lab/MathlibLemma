import Mathlib

/-- For a primitive nonnegative matrix, the left and right Perron-Frobenius eigenvectors can be
normalized to define a stationary distribution. -/
lemma Matrix.IsPrimitive.exists_stationary_dist
    {n : Type*} {A : Matrix n n ℝ}
    [Fintype n] [DecidableEq n]
    (h : Matrix.IsPrimitive A)
    (h_nonneg : ∀ i j, 0 ≤ A i j) :
    ∃ π : n → ℝ, (∀ i, 0 < π i) ∧ (∑ i, π i = 1) ∧
      Matrix.vecMul π A = π := by
  sorry
