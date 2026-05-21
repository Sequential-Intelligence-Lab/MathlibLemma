import Mathlib

@[simp]
lemma diagonal_apply_ne_iff_fixed {α n : Type _} [DecidableEq n] [Zero α]
    (d : n → α) {i j : n} (h : i ≠ j) :
    Matrix.diagonal d i j = 0 := by
  simpa using Matrix.diagonal_apply_ne d h
