import Mathlib

/-- If a nonnegative matrix is irreducible, then every power has no zero column. -/
lemma Matrix.IsIrreducible.no_zero_col_pow
    {n R : Type*} [LinearOrderedRing R] [Fintype n] [DecidableEq n]
    [IsOrderedRing R] [PosMulStrictMono R] [Nontrivial R]
    {A : Matrix n n R} (h : A.IsIrreducible) :
    ∀ k j, ∃ i, 0 < (A ^ k) i j := by
  sorry
