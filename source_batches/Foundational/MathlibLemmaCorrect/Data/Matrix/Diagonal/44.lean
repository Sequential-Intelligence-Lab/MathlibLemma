import Mathlib

lemma diag_updateRow_ne [Zero α] (A : Matrix n n α) {i j : n} (h : j ≠ i) (r : n → α) :
    diag (A.updateRow i r) j = A j j := by
  sorry
