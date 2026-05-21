import Mathlib

lemma Real.summable_one_div_nat_rpow_iff_decay {p : ℝ} :
    Summable (fun n : ℕ => 1 / (n : ℝ) ^ p) ↔
      (IsLittleO (fun n : ℕ => 1) (fun n : ℕ => (n : ℝ) ^ p) atTop) := by
  sorry
