import Mathlib

/-- If every row of a nonnegative matrix has at least one positive entry and the matrix is
irreducible, then a sufficiently large power is strictly positive. -/
lemma Matrix.IsIrreducible.exists_pow_pos_of_row_pos
    {n R : Type*} [LinearOrderedRing R]
    [Fintype n] [DecidableEq n] [IsOrderedRing R] [PosMulStrictMono R] [Nontrivial R]
    {A : Matrix n n R}
    (h_irr : A.IsIrreducible)
    (hrow : ∀ i, ∃ j, 0 < A i j) :
    ∃ k > 0, ∀ i j, 0 < (A ^ k) i j := by
  sorry
