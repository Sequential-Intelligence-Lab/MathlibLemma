import Mathlib

@[simp]
lemma diagonal_apply_ne_iff [Zero α] [DecidableEq n] (d : n → α) {i j : n} (h : i ≠ j) :
    diagonal d i j = 0 := by
  sorry
