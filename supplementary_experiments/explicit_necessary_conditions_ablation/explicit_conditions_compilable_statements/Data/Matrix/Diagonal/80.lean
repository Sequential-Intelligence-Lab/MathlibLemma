import Mathlib

lemma diag_add_eq' {α : Type _} [Add α] {n : Type _} [DecidableEq n] (A B : Matrix n n α) (i : n) :
    Matrix.diag (A + B) i = A i i + B i i := by
  sorry