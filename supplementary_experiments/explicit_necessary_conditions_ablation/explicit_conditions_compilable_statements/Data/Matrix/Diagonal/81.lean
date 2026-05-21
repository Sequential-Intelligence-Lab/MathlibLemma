import Mathlib

lemma diag_zero_eq [Zero α] {n : Type _} [DecidableEq n] (i : n) :
    Matrix.diag (0 : Matrix n n α) i = 0 := by
  sorry