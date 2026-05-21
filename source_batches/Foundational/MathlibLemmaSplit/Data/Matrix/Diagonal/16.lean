import Mathlib

lemma diag_mul_diag [Semiring α] [DecidableEq n] (A B : Matrix n n α) :
    diag (diagonal (diag A) ⬝ B) = fun i => A i i * B i i := by
  sorry
