import Mathlib

lemma Real.rpow_natCast_le_rpow_natCast {x : ℝ} (hx : 0 ≤ x) {m n : ℕ} (hmn : m ≤ n) :
    x ^ (m : ℝ) ≤ x ^ (n : ℝ) := by
  sorry
