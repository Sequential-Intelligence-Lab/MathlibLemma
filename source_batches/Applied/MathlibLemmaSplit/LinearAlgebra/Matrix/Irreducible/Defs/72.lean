import Mathlib

/-- For a primitive nonnegative matrix, the normalized logarithm of entries of powers converges to
the same constant equal to the logarithm of the spectral radius. -/
lemma Matrix.IsPrimitive.entrywise_log_asymptotics
    {n : Type*} {A : Matrix n n ℝ}
    [Fintype n] [DecidableEq n]
    (h : Matrix.IsPrimitive A)
    (h_nonneg : ∀ i j, 0 ≤ A i j) :
    ∀ i j,
      Tendsto (fun k : ℕ => Real.log ((A ^ k) i j) / (k : ℝ)) atTop
        (𝓝 (Real.log (Matrix.spectralRadius A))) := by
  sorry
