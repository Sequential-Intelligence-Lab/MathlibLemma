import Mathlib

/-- For a nonnegative matrix, primitive implies that the norm of powers grows at most
exponentially with the spectral radius. (Rough Perron-Frobenius inspired statement.) -/
lemma Matrix.IsPrimitive.norm_pow_le_spectralRadius_pow
    {n R : Type*} [IsROrC R] [Fintype n]
    {A : Matrix n n R} (h : Matrix.IsPrimitive A)
    (k : ℕ) :
    ∥A ^ k∥ ≤ (Matrix.spectralRadius A) ^ k * ∥(1 : Matrix n n R)∥ := by
  sorry
