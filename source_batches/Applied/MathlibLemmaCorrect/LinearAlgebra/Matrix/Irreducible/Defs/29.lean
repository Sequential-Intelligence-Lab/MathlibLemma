import Mathlib

/-- A matrix is irreducible if and only if its transpose is irreducible (variant with explicit
nonnegativity). -/
lemma Matrix.isIrreducible_iff_isIrreducible_transpose'
    {n R : Type*} [Ring R] [LinearOrder R]
    (A : Matrix n n R)
    (hA : ∀ i j, 0 ≤ A i j) :
    A.IsIrreducible ↔ Aᵀ.IsIrreducible := by
  sorry
