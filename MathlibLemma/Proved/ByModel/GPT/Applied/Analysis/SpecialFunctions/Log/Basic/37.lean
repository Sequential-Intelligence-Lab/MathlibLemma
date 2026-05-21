import Mathlib

lemma Real.log_div_ge_log (x : ℝ) {y : ℝ} (hy : 1 ≤ y) (hx : 0 < x) :
    Real.log (x / y) ≥ Real.log x - Real.log y := by
  -- From 1 ≤ y we get y > 0
  have hy_pos : 0 < y := lt_of_lt_of_le zero_lt_one hy
  -- Convert positivity to non-zeroness for use with `Real.log_div`
  have hx_ne : x ≠ 0 := ne_of_gt hx
  have hy_ne : y ≠ 0 := ne_of_gt hy_pos
  -- Use the exact log-div identity for nonzero x and y
  have hlog : Real.log (x / y) = Real.log x - Real.log y :=
    Real.log_div hx_ne hy_ne
  -- Turn the equality into the desired ≥
  simpa [hlog] using
    (le_rfl : Real.log x - Real.log y ≤ Real.log x - Real.log y)