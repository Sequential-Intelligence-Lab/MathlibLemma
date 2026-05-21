import Mathlib

lemma vecMul_diagonal_right [NonUnitalNonAssocSemiring α] [Fintype m] [DecidableEq m]
    (v w : m → α) :
    v ᵥ* Matrix.diagonal w = fun i => v i * w i := by
  sorry
