import Mathlib

lemma diagonal_diag_mul [Semiring α] [DecidableEq n] (A : Matrix n n α) :
    diagonal (diag A) ⬝ A = A ⬝ diagonal (fun i => 1) := by
  sorry
