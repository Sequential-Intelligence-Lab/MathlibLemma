import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.log_lt_log_add {x y : ℝ} (hx : 0 < x) (hy : 0 < y) :
    Real.log x < Real.log (x + y) := by
  -- Use the fact that the logarithm function is strictly increasing.
  have h : 0 < x + y := by linarith
  -- Apply the strictly increasing property of the logarithm function.
  apply Real.log_lt_log (by linarith) (by linarith)
  -- Use linear arithmetic to confirm the inequalities.
  <;> linarith