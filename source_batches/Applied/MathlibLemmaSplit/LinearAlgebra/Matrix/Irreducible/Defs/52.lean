import Mathlib

/-- In a primitive matrix, the set of lengths of cycles through any vertex generates the full
semigroup `ℕ` from some point on. -/
lemma Matrix.IsPrimitive.cycle_lengths_cofinite
    {n R : Type*} [LinearOrderedRing R] [Fintype n] [DecidableEq n]
    [IsOrderedRing R] [PosMulStrictMono R] [Nontrivial R]
    {A : Matrix n n R} (h : A.IsPrimitive) (i : n) :
    ∃ N, ∀ k ≥ N, ∃ p : Quiver.Path i i, p.length = k := by
  sorry
