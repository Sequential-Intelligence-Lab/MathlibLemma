import Mathlib

/-- For a primitive nonnegative matrix, the normalized powers converge entrywise. -/
lemma Matrix.IsPrimitive.entrywise_limit_pow
    {n : Type*} {A : Matrix n n ℝ}
    [Fintype n] [DecidableEq n]
    (h : Matrix.IsPrimitive A)
    (h_nonneg : ∀ i j, 0 ≤ A i j) :
    ∃ B : Matrix n n ℝ,
      (∀ i j, 0 ≤ B i j) ∧
      Tendsto (fun k : ℕ => (A ^ k) / (Matrix.spectralRadius A) ^ k) atTop (𝓝 B) := by
  sorry
