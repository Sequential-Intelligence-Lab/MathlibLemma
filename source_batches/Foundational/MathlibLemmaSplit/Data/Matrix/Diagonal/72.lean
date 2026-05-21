import Mathlib

lemma diag_smul_right [SMul R α] (r : R) (A : Matrix n n α) :
    diag (A • r) = fun i => A i i • r := by
  sorry
