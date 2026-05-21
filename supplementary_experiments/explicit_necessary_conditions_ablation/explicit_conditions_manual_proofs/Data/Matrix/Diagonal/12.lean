import Mathlib

lemma diag_comp_diagonal' {n α : Type _} [Zero α] [DecidableEq n] (d : n → α) :
    Matrix.diag (Matrix.diagonal d) = d := by
  simpa using Matrix.diag_diagonal d
