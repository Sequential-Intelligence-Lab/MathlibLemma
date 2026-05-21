import Mathlib

lemma diag_diagonal_comp [DecidableEq n] [Zero α] (d : n → α) :
    Matrix.diag (Matrix.diagonal (Matrix.diag (Matrix.diagonal d))) = d := by
  sorry