import Mathlib

/-- If a nonnegative matrix is not irreducible, then there exists a nontrivial partition of the
indices such that some block below the diagonal is zero. -/
lemma Matrix.not_isIrreducible_exists_zero_block_below_diag
    {n R : Type*} [LinearOrderedRing R] [Fintype n] [DecidableEq n]
    {A : Matrix n n R}
    (hA : ∀ i j, 0 ≤ A i j)
    (h_not : ¬ A.IsIrreducible) :
    ∃ (s : Finset n), s.Nonempty ∧ s.card < Fintype.card n ∧
      ∀ i ∈ s, ∀ j ∉ s, A j i = 0 := by
  sorry
