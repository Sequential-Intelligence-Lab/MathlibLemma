import Mathlib

lemma Real.rpow_pos_iff {x y : ℝ} :
    0 < x ^ y ↔ (0 < x ∨ x < 0 ∧ ¬IsInt y) := by
  sorry
