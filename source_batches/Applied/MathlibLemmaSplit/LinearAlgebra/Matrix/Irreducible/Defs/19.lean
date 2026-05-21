import Mathlib

/-- A primitive matrix has at least one strictly positive entry. -/
lemma Matrix.IsPrimitive.exists_pos
    {n R : Type*} [LinearOrderedRing R]
    [Fintype n] [DecidableEq n] [Nontrivial R] [PosMulStrictMono R]
    {A : Matrix n n R} (h : Matrix.IsPrimitive A) :
    ∃ i j, 0 < A i j := by
  sorry
