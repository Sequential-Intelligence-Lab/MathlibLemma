import Mathlib

/-- A nonnegative irreducible matrix is primitive if and only if it has period one. -/
lemma Matrix.IsIrreducible.isPrimitive_iff_period_one
    {n R : Type*} [LinearOrderedRing R] [Fintype n] [DecidableEq n]
    [IsOrderedRing R] [PosMulStrictMono R] [Nontrivial R]
    {A : Matrix n n R} (h : A.IsIrreducible) :
    A.IsPrimitive ↔
      (Nat.gcd (Finset.univ.image
        (fun (p : Σ i : n, Quiver.Path i i) => p.2.length)) = 1) := by
  sorry
