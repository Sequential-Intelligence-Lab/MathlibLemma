import Mathlib

lemma diagonal_diag_fixed {α n : Type _} [Zero α] [DecidableEq n] (M : Matrix n n α) :
    Matrix.diagonal (Matrix.diag M) = Matrix.diagonal (Matrix.diag M) := by
  sorry