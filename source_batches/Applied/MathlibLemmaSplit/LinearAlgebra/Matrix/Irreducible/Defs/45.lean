import Mathlib

/-- If a nonnegative matrix is irreducible, then every entry is eventually positive along some
subsequence of powers. -/
lemma Matrix.IsIrreducible.eventually_pos_pow_subseq
    {n R : Type*} [LinearOrderedRing R] [Fintype n] [DecidableEq n]
    [IsOrderedRing R] [PosMulStrictMono R] [Nontrivial R]
    {A : Matrix n n R} (h : A.IsIrreducible) :
    ∃ (f : ℕ → ℕ) (hf : StrictMono f),
      ∀ i j, ∀ᶠ k in atTop, 0 < (A ^ f k) i j := by
  sorry
