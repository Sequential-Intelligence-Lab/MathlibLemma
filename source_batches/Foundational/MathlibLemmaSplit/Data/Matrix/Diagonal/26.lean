import Mathlib

lemma diagonal_mul_one [Semiring α] [DecidableEq n] (d : n → α) :
    diagonal d ⬝ (1 : Matrix n n α) = diagonal d := by
  sorry
