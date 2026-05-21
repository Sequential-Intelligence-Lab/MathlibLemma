import Mathlib

lemma diagonal_isDiag' {α n : Type _} [Zero α] [DecidableEq n] (d : n → α) :
    Matrix.IsDiag (Matrix.diagonal d) := by
  simp only [Matrix.isDiag_diagonal]
