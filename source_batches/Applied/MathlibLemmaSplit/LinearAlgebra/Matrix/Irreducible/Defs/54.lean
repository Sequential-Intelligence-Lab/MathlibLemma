import Mathlib

/-- A primitive matrix over `ℚ` has a rational eigenvector with positive entries corresponding to
its spectral radius. -/
lemma Matrix.IsPrimitive.exists_pos_eigenvector_spectralRadius_rat
    {n : Type*} {A : Matrix n n ℚ}
    [Fintype n] [DecidableEq n]
    (h : Matrix.IsPrimitive A)
    (h_nonneg : ∀ i j, 0 ≤ A i j) :
    ∃ v : n → ℚ, (∀ i, 0 < v i) ∧
      A.mulVec v = (Matrix.spectralRadius A) • v := by
  sorry
