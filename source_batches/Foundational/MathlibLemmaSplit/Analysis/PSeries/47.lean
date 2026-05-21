import Mathlib

lemma Real.summable_one_div_int_add_rpow_pos (a : ℝ) {s : ℝ} (hs : 1 < s) :
    Summable (fun n : ℤ => 1 / |n + a| ^ s) := by
  sorry
