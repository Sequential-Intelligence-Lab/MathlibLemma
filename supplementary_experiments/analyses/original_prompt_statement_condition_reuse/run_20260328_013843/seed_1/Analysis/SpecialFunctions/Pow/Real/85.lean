import Mathlib

lemma Real.rpow_nonneg_iff {x y : ℝ} :
    0 ≤ Real.rpow x y ↔ x ≠ 0 ∨ y = 0 ∨ 0 ≤ x := by
  sorry