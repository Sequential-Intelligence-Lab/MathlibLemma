import Mathlib

/-- If a matrix is irreducible and nonnegative, then every entry of some power is strictly positive. -/
lemma Matrix.IsIrreducible.exists_pow_all_pos
    {n R : Type*} [LinearOrderedRing R] [Fintype n] [DecidableEq n]
    [IsOrderedRing R] [PosMulStrictMono R] [Nontrivial R]
    {A : Matrix n n R}
    (h : A.IsIrreducible) :
    ∃ k > 0, ∀ i j, 0 < (A ^ k) i j := by
  sorry
