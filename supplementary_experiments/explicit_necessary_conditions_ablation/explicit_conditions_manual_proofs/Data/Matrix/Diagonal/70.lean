import Mathlib

lemma diag_congr {n : Type _} {α : Type _} [DecidableEq n] [Zero α]
    (A B : Matrix n n α) (h : A = B) :
    Matrix.diag A = Matrix.diag B := by
  simpa [h]
