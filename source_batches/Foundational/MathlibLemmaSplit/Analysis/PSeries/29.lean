import Mathlib

lemma Real.summable_nat_rpow_inv_nonneg {p : ℝ} (hp : 0 ≤ p) :
    Summable (fun n : ℕ => ((n : ℝ) ^ p)⁻¹) ↔ 1 < p := by
  sorry
