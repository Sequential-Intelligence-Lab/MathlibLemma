import Mathlib

lemma Real.log_div_self' {x : ℝ} (hx : x ≠ 0) :
    Real.log (x / x) = 0 := by
  have hx' : x / x = (1 : ℝ) := div_self hx
  simpa [hx'] using Real.log_one