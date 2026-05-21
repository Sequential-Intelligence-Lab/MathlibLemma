import Mathlib

lemma Real.summable_abs_int_rpow_ge {b : ℝ} (hb : 1 ≤ b) (hgt : 1 < b) :
    Summable (fun n : ℤ => |(n : ℝ)| ^ (-b)) := by
  sorry
