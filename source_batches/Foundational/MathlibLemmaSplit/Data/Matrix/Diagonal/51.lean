import Mathlib

lemma diagonal_inv [DivisionRing α] [DecidableEq n] (d : n → α)
    (h : ∀ i, d i ≠ 0) :
    (diagonal d)⁻¹ = diagonal fun i => (d i)⁻¹ := by
  sorry
