import Mathlib

lemma Real.summable_int_add_rpow_neg (a : ℝ) {s : ℝ} (hs : 1 < s) :
    Summable fun n : ℤ => |n + a| ^ (-s) := by
  sorry
