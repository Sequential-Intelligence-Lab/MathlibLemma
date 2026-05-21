import Mathlib

lemma Real.log_rpow_natCast {x : ℝ} (hx : 0 < x) (n : ℕ) :
    log (x ^ (n : ℝ)) = (n : ℝ) * log x := by
  sorry
