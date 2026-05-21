import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.log_mul_le_add_log_add_log {x y : ℝ} (hx : 0 < x) (hy : 0 < y) :
    Real.log (x * y) ≤ Real.log x + Real.log y := by
  have h_exp_log_x : Real.exp (Real.log x) = x := by
    rw [Real.exp_log hx]
    <;>
    norm_num
  
  have h_exp_log_y : Real.exp (Real.log y) = y := by
    rw [Real.exp_log hy]
    <;>
    norm_num
  
  have h_exp_add : Real.exp (Real.log x + Real.log y) = Real.exp (Real.log x) * Real.exp (Real.log y) := by
    rw [Real.exp_add]
    <;>
    norm_num
  
  have h_exp_log_mul : Real.exp (Real.log (x * y)) = x * y := by
    rw [Real.exp_log (by positivity)]
    <;>
    norm_num
  
  have h_exp_log_x_y : Real.exp (Real.log x + Real.log y) = x * y := by
    calc
      Real.exp (Real.log x + Real.log y) = Real.exp (Real.log x) * Real.exp (Real.log y) := by
        rw [h_exp_add]
      _ = x * y := by
        rw [h_exp_log_x, h_exp_log_y]
        <;>
        ring
        <;>
        norm_num
  
  have h_main : Real.log x + Real.log y = Real.log (x * y) := by
    have h₁ : Real.exp (Real.log x + Real.log y) = Real.exp (Real.log (x * y)) := by
      rw [h_exp_log_x_y]
      <;>
      rw [h_exp_log_mul]
      <;>
      ring
      <;>
      norm_num
    have h₂ : Real.log x + Real.log y = Real.log (x * y) := by
      apply Real.exp_injective
      rw [h₁]
    exact h₂
  
  have h_final : Real.log (x * y) ≤ Real.log x + Real.log y := by
    linarith
  
  exact h_final
