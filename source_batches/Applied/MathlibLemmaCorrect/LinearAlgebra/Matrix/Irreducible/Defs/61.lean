import Mathlib

/-- For an irreducible nonnegative matrix, the spectral radius is strictly positive. -/
lemma Matrix.IsIrreducible.spectralRadius_pos
    {n : Type*} {A : Matrix n n ℝ}
    [Fintype n] [DecidableEq n]
    (h : Matrix.IsIrreducible A)
    (h_nonneg : ∀ i j, 0 ≤ A i j) :
    0 < Matrix.spectralRadius A := by
  sorry
