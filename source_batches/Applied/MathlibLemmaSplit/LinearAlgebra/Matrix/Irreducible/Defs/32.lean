import Mathlib

/-- A nonnegative block upper triangular matrix is irreducible only if it has a single diagonal
block. -/
lemma Matrix.IsIrreducible.blockUpperTriangular_eq_single_block
    {n₁ n₂ R : Type*} [LinearOrderedRing R]
    (A11 : Matrix n₁ n₁ R) (A12 : Matrix n₁ n₂ R)
    (A22 : Matrix n₂ n₂ R)
    (h : (Matrix.blockDiag A11 A22).IsIrreducible)
    (hA_nonneg : ∀ i j, 0 ≤ (Matrix.blockDiag A11 A22) i j) :
    (Subsingleton n₁ ∧ IsEmpty n₂) ∨ (Subsingleton n₂ ∧ IsEmpty n₁) := by
  sorry
