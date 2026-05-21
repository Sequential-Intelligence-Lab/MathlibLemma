import Mathlib

lemma diagonal_isHermitian_iff [Semiring α] [StarSemiring α] [DecidableEq n] (d : n → α) :
    Matrix.IsHermitian (diagonal d) ↔ ∀ i, star (d i) = d i := by
  sorry
