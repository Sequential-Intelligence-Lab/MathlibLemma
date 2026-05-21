import Mathlib

lemma Real.summable_nat_add_rpow_neg (a : ℝ) {s : ℝ} (hs : 1 < s) :
    Summable fun n : ℕ => |n + a| ^ (-s) := by
  sorry
