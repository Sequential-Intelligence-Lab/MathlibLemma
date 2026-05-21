import Mathlib

lemma diagonal_eq_scalar_iff_fixed {α n} [DecidableEq n] [Fintype n] [Semiring α]
    (d : n → α) (a : α) :
    Matrix.diagonal d = Matrix.scalar n a ↔ ∀ i, d i = a := by
  sorry