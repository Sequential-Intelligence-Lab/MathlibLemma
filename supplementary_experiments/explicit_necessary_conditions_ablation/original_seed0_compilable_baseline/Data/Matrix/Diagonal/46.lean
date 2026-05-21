import Mathlib

open Matrix

lemma diag_updateColumn_ne
    {α n : Type _} [Zero α] [DecidableEq n]
    (A : Matrix n n α) {i j : n} (h : j ≠ i) (c : n → α) :
    Matrix.diag A j = A j j := by
  sorry