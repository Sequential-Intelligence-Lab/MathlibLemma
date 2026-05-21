import Mathlib

lemma Real.rpow_add_le_add_rpow_iff
    {p : ℝ} {a b : ℝ} (ha : 0 < a) (hb : 0 < b)
    (hp0 : 0 < p) (hp1 : p < 1) :
    (a + b) ^ p ≤ a ^ p + b ^ p ∧
      ((a + b) ^ p = a ^ p + b ^ p ↔ a = b) := by
  sorry
