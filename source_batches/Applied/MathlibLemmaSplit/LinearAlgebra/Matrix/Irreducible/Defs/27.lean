import Mathlib

/-- Positivity of an entry is determined by the quiver. -/
lemma Matrix.toQuiver_pos_iff
    {n R : Type*} [Ring R] [LinearOrder R]
    (A : Matrix n n R) (i j : n) :
    (0 < A i j) ↔ Nonempty (Quiver.Hom i j) := by
  sorry
