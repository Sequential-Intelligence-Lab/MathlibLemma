import Mathlib

lemma Real.log_mul_ge_add_log_add_log {x y : ℝ} (hx : 1 ≤ x) (hy : 1 ≤ y) :
    Real.log (x * y) ≥ Real.log x + Real.log y := by
  -- From 1 ≤ x and 1 ≤ y we get positivity of x and y
  have hx0 : 0 < x := lt_of_lt_of_le (zero_lt_one : (0 : ℝ) < 1) hx
  have hy0 : 0 < y := lt_of_lt_of_le (zero_lt_one : (0 : ℝ) < 1) hy
  -- Positivity implies non-zeroness
  have hx_ne : x ≠ 0 := ne_of_gt hx0
  have hy_ne : y ≠ 0 := ne_of_gt hy0
  -- Use the logarithm multiplicative identity
  have hlog : Real.log (x * y) = Real.log x + Real.log y :=
    Real.log_mul hx_ne hy_ne
  -- Equality implies the desired inequality
  simpa [hlog]