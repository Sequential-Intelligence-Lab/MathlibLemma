import Mathlib

lemma Real.summable_one_div_nat_add_rpow_pos (a : ℝ) {s : ℝ} (hs : 1 < s) :
    Summable (fun n : ℕ => 1 / |n + a| ^ s) := by
  sorry
