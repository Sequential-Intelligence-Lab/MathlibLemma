import Mathlib

lemma diag_neg_eq [Neg α] (A : Matrix n n α) (i : n) :
    diag (-A) i = - A i i := by
  sorry
