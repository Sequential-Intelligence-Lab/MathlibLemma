import Mathlib

lemma diag_updateColumn_self [Zero α] (A : Matrix n n α) (i : n) (c : n → α) :
    diag (A.updateColumn i c) i = c i := by
  sorry
