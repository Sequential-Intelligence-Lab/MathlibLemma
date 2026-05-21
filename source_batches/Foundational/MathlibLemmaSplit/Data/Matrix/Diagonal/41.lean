import Mathlib

lemma diag_mul_diagonal [Semiring α] [DecidableEq n] (A : Matrix n n α) (d : n → α) :
    diag (A ⬝ diagonal d) = fun i => A i i * d i := by
  sorry
