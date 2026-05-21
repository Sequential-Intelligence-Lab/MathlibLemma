import Mathlib

lemma diagonal_eq_scalar_iff [Zero α] [DecidableEq n] (d : n → α) (a : α) :
    diagonal d = Matrix.scalar n a ↔ ∀ i, d i = a := by
  sorry
