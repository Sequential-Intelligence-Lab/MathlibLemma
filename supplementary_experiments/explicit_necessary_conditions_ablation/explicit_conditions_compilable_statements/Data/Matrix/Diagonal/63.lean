import Mathlib

lemma diagonal_transpose_eq_self_fix
    {α : Type _} {n : Type _} [DecidableEq n] [Zero α] (d : n → α) :
    Matrix.transpose (Matrix.diagonal d) = Matrix.diagonal d := by
  sorry