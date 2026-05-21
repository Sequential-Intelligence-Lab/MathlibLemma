import Mathlib

lemma mulVec_diagonal_left [NonUnitalNonAssocSemiring α] [Fintype m] [DecidableEq m]
    (v w : m → α) :
    Matrix.diagonal v *ᵥ w = fun i => v i * w i := by
  sorry
