import Mathlib

lemma Real.summable_abs_int_rpow_shift {b : ℝ} (hb : 1 < b) (k : ℤ) :
    Summable fun n : ℤ => |(n + k : ℤ) : ℝ| ^ (-b) := by
  sorry
