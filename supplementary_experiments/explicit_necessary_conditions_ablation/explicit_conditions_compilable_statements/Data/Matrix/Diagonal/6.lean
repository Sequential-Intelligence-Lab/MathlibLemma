import Mathlib

lemma diagonal_ne_zero_iff' {n α : Type _} [Zero α] [DecidableEq n] {d : n → α} :
    Matrix.diagonal d ≠ (0 : Matrix n n α) ↔ ∃ i, d i ≠ 0 := by
  sorry