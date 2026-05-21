import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.log_lt_log_add {x y : ℝ} (hx : 0 < x) (hy : 0 < y) :
    Real.log x < Real.log (x + y) := by
  have h_sum_pos : 0 < x + y := by
    linarith
  
  have h_lt : x < x + y := by
    linarith
  
  have h_main : Real.log x < Real.log (x + y) := by
    apply Real.log_lt_log (by linarith)
    <;> linarith
  
  exact h_main
