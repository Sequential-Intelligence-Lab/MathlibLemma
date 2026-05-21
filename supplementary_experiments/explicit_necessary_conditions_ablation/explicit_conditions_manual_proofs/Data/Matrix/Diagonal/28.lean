import Mathlib

lemma diagonal_pow_fixed {n : Type _} {α : Type _} [DecidableEq n] [Fintype n] [Semiring α]
    (d : n → α) (k : ℕ) :
    (Matrix.diagonal d : Matrix n n α) ^ k =
      Matrix.diagonal (fun i => (d i) ^ k) := by
  simpa using Matrix.diagonal_pow d k
