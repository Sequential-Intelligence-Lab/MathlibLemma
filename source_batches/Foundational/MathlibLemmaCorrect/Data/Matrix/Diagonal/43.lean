import Mathlib

lemma diag_updateRow_self [Zero α] (A : Matrix n n α) (i : n) (r : n → α) :
    diag (A.updateRow i r) i = r i := by
  sorry
