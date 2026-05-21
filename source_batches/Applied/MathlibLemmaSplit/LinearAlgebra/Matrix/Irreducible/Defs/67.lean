import Mathlib

/-- For a primitive nonnegative matrix, the eigenvalue of maximal modulus is real. -/
lemma Matrix.IsPrimitive.max_eigenvalue_real
    {n : Type*} {A : Matrix n n ℂ}
    [Fintype n] [DecidableEq n]
    (h : Matrix.IsPrimitive A)
    (h_nonneg : ∀ i j, 0 ≤ (Complex.re (A i j))) :
    ∃ r : ℝ, Matrix.spectralRadius A = r := by
  sorry
