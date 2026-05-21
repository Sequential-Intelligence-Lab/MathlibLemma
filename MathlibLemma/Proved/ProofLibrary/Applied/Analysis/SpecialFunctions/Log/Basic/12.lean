import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.log_mul_ge_add_log_add_log {x y : ℝ} (hx : 1 ≤ x) (hy : 1 ≤ y) :
    Real.log (x * y) ≥ Real.log x + Real.log y := by
  have hx_pos : 0 < x := by
    linarith
  
  have hy_pos : 0 < y := by
    linarith
  
  have hx_ne_zero : x ≠ 0 := by
    intro h
    linarith
  
  have hy_ne_zero : y ≠ 0 := by
    intro h
    linarith
  
  have h_log_mul : Real.log (x * y) = Real.log x + Real.log y := by
    have h₁ : Real.log (x * y) = Real.log x + Real.log y := by
      rw [Real.log_mul (by positivity) (by positivity)]
    rw [h₁]
  
  have h_main : Real.log (x * y) ≥ Real.log x + Real.log y := by
    rw [h_log_mul]
    <;>
    linarith
  
  exact h_main
