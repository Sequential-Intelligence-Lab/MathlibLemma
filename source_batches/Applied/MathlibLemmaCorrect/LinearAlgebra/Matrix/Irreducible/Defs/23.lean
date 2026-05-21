import Mathlib

/-- A primitive matrix is aperiodic in the sense that the gcd of cycle lengths is 1. -/
lemma Matrix.IsPrimitive.gcd_cycle_lengths_eq_one
    {n R : Type*} [LinearOrderedRing R] [Fintype n] [DecidableEq n] [Nontrivial R] [PosMulStrictMono R]
    {A : Matrix n n R} (h : Matrix.IsPrimitive A) :
    Nat.gcd (Finset.univ.image (fun (p : Σ i : n, Quiver.Path i i) => p.2.length)) = 1 := by
  sorry
