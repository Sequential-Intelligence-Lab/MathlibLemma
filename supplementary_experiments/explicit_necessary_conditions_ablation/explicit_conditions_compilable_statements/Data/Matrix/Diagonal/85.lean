import Mathlib

lemma diag_transpose_eq'
    (n : Type _) (α : Type _) [DecidableEq n] (A : Matrix n n α) (i : n) :
    Matrix.diag A.transpose i = A i i := by
  sorry