import Mathlib

lemma diagonal_nonempty_iff' [Zero α] [Fintype n] [DecidableEq n] {d : n → α} :
    (∃ i, d i ≠ 0) ↔ Matrix.diagonal d ≠ (0 : Matrix n n α) := by
  sorry