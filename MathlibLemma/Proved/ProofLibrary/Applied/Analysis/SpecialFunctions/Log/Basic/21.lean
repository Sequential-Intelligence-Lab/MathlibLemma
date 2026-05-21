import Mathlib

lemma Real.log_div_self' {x : ℝ} (hx : x ≠ 0) :
    Real.log (x / x) = 0 := by
  simpa using Real.log_one
