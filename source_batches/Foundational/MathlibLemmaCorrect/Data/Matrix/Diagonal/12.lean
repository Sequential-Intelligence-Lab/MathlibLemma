import Mathlib

lemma diag_comp_diagonal [Zero α] [DecidableEq n] (d : n → α) :
    diag (diagonal d) = d := by
  sorry
