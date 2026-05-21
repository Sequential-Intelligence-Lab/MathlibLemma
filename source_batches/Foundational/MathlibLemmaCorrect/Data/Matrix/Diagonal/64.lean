import Mathlib

lemma diag_one_mul [Semiring α] [DecidableEq n] (A : Matrix n n α) :
    diag ((1 : Matrix n n α) ⬝ A) = diag A := by
  sorry
