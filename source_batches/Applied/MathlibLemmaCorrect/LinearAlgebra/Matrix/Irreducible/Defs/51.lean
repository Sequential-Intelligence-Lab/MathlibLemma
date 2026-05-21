import Mathlib

/-- If a nonnegative matrix is irreducible, then for any nonempty proper subset of indices, there
exists a positive entry from outside the subset to inside. -/
lemma Matrix.IsIrreducible.exists_pos_entry_crossing_subset
    {n R : Type*} [LinearOrderedRing R] [Fintype n] [DecidableEq n]
    {A : Matrix n n R} (h : A.IsIrreducible)
    (s : Finset n) (hs₁ : s.Nonempty) (hs₂ : s.card < Fintype.card n) :
    ∃ i ∈ s, ∃ j ∉ s, 0 < A j i := by
  sorry
