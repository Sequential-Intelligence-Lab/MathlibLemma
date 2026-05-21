import Mathlib

lemma diag_diagonal_comp [Zero α] [DecidableEq n] (d : n → α) :
    diag (diagonal (diag (diagonal d))) = d := by
  sorry
