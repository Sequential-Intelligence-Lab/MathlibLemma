import Mathlib

/-- If a primitive matrix acts on a nonnegative vector, then sufficiently high powers send it to a
strictly positive vector. -/
lemma Matrix.IsPrimitive.iterate_vec_pos
    {n R : Type*} [LinearOrderedRing R] [Fintype n] [DecidableEq n]
    [IsOrderedRing R] [PosMulStrictMono R] [Nontrivial R]
    {A : Matrix n n R} (h : Matrix.IsPrimitive A)
    {x : n → R} (hx_nonneg : ∀ i, 0 ≤ x i) (hx_ne : ∃ i, x i ≠ 0) :
    ∃ N, ∀ k ≥ N, ∀ i, 0 < (A ^ k).mulVec x i := by
  sorry
