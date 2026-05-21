import Mathlib

open Matrix

variable {α n : Type*} [DecidableEq n] [Zero α]

lemma diag_congr (A B : Matrix n n α) (h : A = B) :
    Matrix.diag A = Matrix.diag B := by
  simpa [h]
