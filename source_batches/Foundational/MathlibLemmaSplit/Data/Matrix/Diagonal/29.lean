import Mathlib

lemma diagonal_isROrC_isHermitian [IsROrC α] [DecidableEq n] (d : n → α) :
    Matrix.IsHermitian (diagonal d) ↔ ∀ i, IsROrC.isReal (d i) := by
  sorry
