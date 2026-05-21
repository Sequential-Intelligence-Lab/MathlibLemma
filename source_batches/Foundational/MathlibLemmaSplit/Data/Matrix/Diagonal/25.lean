import Mathlib

lemma diagonal_one_mul [Semiring α] [DecidableEq n] (d : n → α) :
    (1 : Matrix n n α) ⬝ diagonal d = diagonal d := by
  sorry
