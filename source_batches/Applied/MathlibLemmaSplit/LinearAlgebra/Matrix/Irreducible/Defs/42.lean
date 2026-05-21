import Mathlib

/-- If a nonnegative matrix has a positive power, then it is irreducible. -/
lemma Matrix.exists_pow_pos_isIrreducible
    {n R : Type*} [LinearOrderedRing R] [Fintype n] [DecidableEq n]
    [IsOrderedRing R] [PosMulStrictMono R] [Nontrivial R]
    {A : Matrix n n R}
    (hA : ∀ i j, 0 ≤ A i j)
    (hpos : ∃ k > 0, ∀ i j, 0 < (A ^ k) i j) :
    A.IsIrreducible := by
  sorry
