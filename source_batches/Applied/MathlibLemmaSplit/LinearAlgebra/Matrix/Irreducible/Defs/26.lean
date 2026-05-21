import Mathlib

/-- Two matrices with the same associated quiver have the same pattern of zero/nonzero entries. -/
lemma Matrix.toQuiver_eq_iff_pos_pattern
    {n R : Type*} [Ring R] [LinearOrder R]
    (A B : Matrix n n R) :
    Matrix.toQuiver A = Matrix.toQuiver B ↔
      ∀ i j, (0 < A i j ↔ 0 < B i j) := by
  sorry
