import Mathlib

/-- For an irreducible matrix, cycle lengths through any vertex lie in an arithmetic progression
with difference equal to the period. -/
lemma Matrix.IsIrreducible.cycle_lengths_arithProg
    {n R : Type*} [LinearOrderedRing R] [Fintype n] [DecidableEq n]
    [IsOrderedRing R] [PosMulStrictMono R] [Nontrivial R]
    {A : Matrix n n R} (h : A.IsIrreducible) (i : n) :
    ∃ d ≥ 1, ∃ N, ∀ k ≥ N, ∃ p : Quiver.Path i i, p.length = d * k := by
  sorry
