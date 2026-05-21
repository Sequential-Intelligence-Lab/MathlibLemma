import Mathlib

lemma NNReal.summable_nat_rpow_iff {p : ℝ} :
    Summable (fun n : ℕ => (n : ℝ≥0) ^ p) ↔ p < -1 := by
  sorry
