import Mathlib

lemma diag_comp_diagonal [Zero α] [DecidableEq n] (d : n → α) :
    Matrix.diag (Matrix.diagonal d) = d := by
  -- This is exactly `Matrix.diag_diagonal` from mathlib
  simpa using Matrix.diag_diagonal d