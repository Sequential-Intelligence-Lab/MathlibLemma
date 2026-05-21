import Mathlib

lemma Real.summable_nat_rpow_inv_pos {p : ℝ} (hp : 1 < p) :
    Summable (fun n : ℕ => ((n : ℝ) ^ p)⁻¹) := by
  sorry
