import Mathlib

lemma diag_diagonal_mul [Semiring α] [DecidableEq n] (d : n → α) (A : Matrix n n α) :
    diag (diagonal d ⬝ A) = fun i => d i * A i i := by
  sorry
