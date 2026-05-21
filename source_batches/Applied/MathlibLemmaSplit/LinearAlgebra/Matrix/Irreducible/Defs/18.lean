import Mathlib

/-- A primitive matrix has strictly positive diagonal. -/
lemma Matrix.IsPrimitive.diag_pos
    {n R : Type*} [LinearOrderedRing R]
    [Fintype n] [DecidableEq n] [Nontrivial R] [PosMulStrictMono R]
    {A : Matrix n n R} (h : Matrix.IsPrimitive A) :
    ∀ i, 0 < A i i := by
  sorry
