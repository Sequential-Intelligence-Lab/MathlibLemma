import Mathlib

lemma Real.log_le_log_of_abs_le_abs {x y : ℝ}
    (hx : 0 < |x|) (hy : 0 < |y|) (hxy : |x| ≤ |y|) :
    Real.log |x| ≤ Real.log |y| := by
  -- We use the monotonicity of log on (0, ∞) via `Real.log_le_log`.
  -- It only requires positivity of the first argument and the inequality.
  exact Real.log_le_log hx hxy