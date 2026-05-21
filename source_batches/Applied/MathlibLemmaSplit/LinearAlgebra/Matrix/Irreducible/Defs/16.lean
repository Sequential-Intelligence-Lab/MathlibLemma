import Mathlib

/-- In an irreducible nonnegative matrix, every diagonal entry of some power is strictly positive. -/
lemma Matrix.IsIrreducible.exists_pow_diag_pos
    {n R : Type*} [LinearOrderedRing R]
    [Fintype n] [DecidableEq n] [Nontrivial R] [PosMulStrictMono R]
    {A : Matrix n n R} (h : Matrix.IsIrreducible A) :
    ∃ k > 0, ∀ i, 0 < (A ^ k) i i := by
  sorry
