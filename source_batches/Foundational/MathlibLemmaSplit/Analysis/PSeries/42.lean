import Mathlib

lemma Real.summable_nat_rpow_neg {p : ℝ} (hp : 1 < p) :
    Summable (fun n : ℕ => (n : ℝ) ^ (-p)) := by
  sorry
