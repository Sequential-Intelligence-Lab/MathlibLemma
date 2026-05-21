import Mathlib

lemma Real.add_rpow_le_rpow_add_iff
    {p : ℝ} {a b : ℝ} (ha : 0 < a) (hb : 0 < b) (hp1 : 1 < p) :
    a ^ p + b ^ p ≤ (a + b) ^ p ∧
      (a ^ p + b ^ p = (a + b) ^ p ↔ a = b) := by
  sorry
