import Mathlib

/-- A strongly connected quiver with a self-loop at every vertex corresponds to a matrix with
positive diagonal. -/
lemma Matrix.toQuiver_selfLoop_iff_diag_pos
    {n R : Type*} [Ring R] [LinearOrder R]
    (A : Matrix n n R) :
    (∀ i, Nonempty ((Matrix.toQuiver A).Hom i i)) ↔ ∀ i, 0 < A i i := by
  sorry
