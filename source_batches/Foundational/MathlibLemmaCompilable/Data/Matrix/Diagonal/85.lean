import Mathlib

open Matrix

variable {n : Type _} [DecidableEq n]
variable {α : Type _} [Semiring α]

lemma diag_transpose_eq (A : Matrix n n α) (i : n) :
    Matrix.diag Aᵀ i = A i i := by
  sorry