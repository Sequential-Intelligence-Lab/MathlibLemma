import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.log_neg_of_between_zero_one {x : ℝ} (hx : 0 < x) (hx1 : x < 1) :
    Real.log x < 0 := by
  -- Use the property that log(x) < 0 if and only if 0 < x < 1
  rw [Real.log_neg_iff]
  -- Show that 0 < x and x < 1, which is given by the assumptions hx and hx1
  <;> nlinarith
  -- Use nlinarith to solve the inequalities and confirm the result
  <;> nlinarith
  <;> nlinarith
  <;> nlinarith