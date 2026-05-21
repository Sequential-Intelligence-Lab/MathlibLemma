import Mathlib

lemma diag_mul_one [Semiring α] [DecidableEq n] (A : Matrix n n α) :
    diag (A ⬝ (1 : Matrix n n α)) = diag A := by
  sorry
