import Mathlib

lemma diagonal_diag_eq_self_of_isDiag' {α n} [Zero α] [DecidableEq n]
    {A : Matrix n n α} (h : Matrix.IsDiag A) :
    Matrix.diagonal (Matrix.diag A) = A := by
  simpa using h.diagonal_diag
