import Mathlib

lemma Real.log_mul_le_add_log_add_log {x y : ℝ} (hx : 0 < x) (hy : 0 < y) :
    Real.log (x * y) ≤ Real.log x + Real.log y := by
  -- Convert positivity to non-zeroness for use with `Real.log_mul`
  have hx' : x ≠ 0 := ne_of_gt hx
  have hy' : y ≠ 0 := ne_of_gt hy
  -- Use the exact equality `Real.log_mul` and then the inequality is trivial
  simpa [Real.log_mul hx' hy']