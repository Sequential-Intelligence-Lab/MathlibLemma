import Mathlib

lemma diagonal_isDiag [Zero α] [DecidableEq n] (d : n → α) :
    Matrix.IsDiag (diagonal d) := by
  sorry
