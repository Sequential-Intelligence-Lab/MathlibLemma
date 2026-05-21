import Mathlib

/-- For a primitive nonnegative matrix, the logarithm of the norm of powers is asymptotically
linear in the exponent with slope the logarithm of the spectral radius. -/
lemma Matrix.IsPrimitive.asymptotics_log_norm_pow
    {n : Type*} {A : Matrix n n ℝ}
    [Fintype n] [DecidableEq n]
    (h : Matrix.IsPrimitive A)
    (h_nonneg : ∀ i j, 0 ≤ A i j) :
    IsBigOWith 1 atTop
      (fun k : ℕ => Real.log ∥A ^ k∥)
      (fun k : ℕ => (k : ℝ) * Real.log (Matrix.spectralRadius A)) := by
  sorry
