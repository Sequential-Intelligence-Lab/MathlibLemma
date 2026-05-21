import Mathlib

/-- A primitive matrix has period one. -/
lemma Matrix.IsPrimitive.period_eq_one
    {n R : Type*} [LinearOrderedRing R] [Fintype n] [DecidableEq n] [Nontrivial R] [PosMulStrictMono R]
    {A : Matrix n n R} (h : Matrix.IsPrimitive A) :
    ∀ i, Nat.gcd (Finset.univ.image (fun (p : Σ (p' : Quiver.Path i i), True) => p'.1.length)) = 1 := by
  sorry
