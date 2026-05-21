import Mathlib

/-- If a nonnegative matrix is primitive, then all entries of sufficiently large powers are strictly
positive. -/
lemma Matrix.IsPrimitive.exists_pow_succ_pos
    {n R : Type*} [LinearOrderedRing R]
    [Fintype n] [DecidableEq n] [Nontrivial R] [PosMulStrictMono R]
    {A : Matrix n n R} (h : Matrix.IsPrimitive A) :
    ∃ N, ∀ k ≥ N, ∀ i j, 0 < (A ^ k) i j := by
  sorry
