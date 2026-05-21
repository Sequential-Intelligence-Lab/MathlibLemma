import Mathlib

lemma Real.log_rpow_intCast {x : ℝ} (hx : 0 < x) (n : ℤ) :
    log (x ^ (n : ℝ)) = (n : ℝ) * log x := by
  sorry
