import Mathlib

/-- For an irreducible matrix, the gcd of lengths of closed walks is the index of imprimitivity. -/
lemma Matrix.IsIrreducible.gcd_cycle_lengths_eq_period
    {n R : Type*} [LinearOrderedRing R] [Fintype n] [DecidableEq n] [Nontrivial R] [PosMulStrictMono R]
    {A : Matrix n n R} (h : Matrix.IsIrreducible A) :
    ∃ d ≥ 1,
      Nat.gcd (Finset.univ.image (fun (p : Σ i : n, Quiver.Path i i) => p.2.length)) = d := by
  sorry
