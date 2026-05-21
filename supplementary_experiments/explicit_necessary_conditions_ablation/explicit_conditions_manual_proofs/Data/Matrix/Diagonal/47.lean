import Mathlib

lemma diag_diagonal_eq_map_fixed {α n : Type _} [Zero α] [DecidableEq n] (d : n → α) :
    Matrix.diag (Matrix.diagonal d) = d := by
  simpa using Matrix.diag_diagonal d
