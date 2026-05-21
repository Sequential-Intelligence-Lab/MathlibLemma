import Mathlib

lemma NNReal.summable_nat_rpow_inv_iff {p : ℝ} :
    Summable (fun n : ℕ => ((n : ℝ≥0) ^ p)⁻¹) ↔ 1 < p := by
  sorry
