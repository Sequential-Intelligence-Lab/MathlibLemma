import Mathlib

/-- A nonnegative irreducible matrix admits a positive left eigenvector for the spectral radius. -/
lemma Matrix.IsIrreducible.exists_pos_left_eigenvector_spectralRadius
    {n : Type*} {A : Matrix n n ℝ}
    [Fintype n] [DecidableEq n]
    (h : Matrix.IsIrreducible A)
    (h_nonneg : ∀ i j, 0 ≤ A i j) :
    ∃ v : n → ℝ, (∀ i, 0 < v i) ∧
      Matrix.vecMul v A = (Matrix.spectralRadius A) • v := by
  sorry
