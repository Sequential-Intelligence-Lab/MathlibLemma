import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.log_le_log_add (x : ℝ) {y : ℝ} (hy : 0 ≤ y) (hx : 0 < x) :
    Real.log x ≤ Real.log (x + y) := by
  -- Use the property of logarithms that log(x) ≤ log(y) if and only if x ≤ y for x, y > 0.
  rw [Real.log_le_log_iff] <;> linarith
  -- Ensure x + y > 0, which is true since x > 0 and y ≥ 0.
  <;> nlinarith
  -- Ensure x > 0, which is given.
  <;> nlinarith