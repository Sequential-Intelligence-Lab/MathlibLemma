import Mathlib

lemma diag_updateColumn_ne [Zero α] (A : Matrix n n α) {i j : n} (h : j ≠ i) (c : n → α) :
    diag (A.updateColumn i c) j = A j j := by
  sorry
