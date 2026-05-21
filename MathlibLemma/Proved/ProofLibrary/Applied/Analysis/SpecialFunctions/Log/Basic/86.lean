import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.monotone_log_on_Icc {a b : ℝ} (ha : 0 < a) (hab : a ≤ b) :
    MonotoneOn Real.log (Set.Icc a b) := by
  have h_main : MonotoneOn Real.log (Set.Icc a b) := by
    intro x hx y hy hxy
    have hx' : a ≤ x := hx.1
    have hy' : a ≤ y := hy.1
    have hx'' : x ≤ b := hx.2
    have hy'' : y ≤ b := hy.2
    have hx_pos : 0 < x := by linarith
    have hy_pos : 0 < y := by linarith
    -- Use the property of the logarithm function that if 0 < x ≤ y, then log x ≤ log y
    have hlog : Real.log x ≤ Real.log y := Real.log_le_log (by linarith) hxy
    exact hlog
  exact h_main
