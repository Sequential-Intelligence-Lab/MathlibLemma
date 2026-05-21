import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.rpow_add_log_exp (x y : ℝ) :
    exp x ^ y = exp (x * y) := by
  have h_pos : exp x > 0 := by
    apply Real.exp_pos
  
  have h_rpow : exp x ^ y = exp (y * Real.log (exp x)) := by
    rw [Real.rpow_def_of_pos h_pos]
    <;> ring_nf
    <;> field_simp [Real.log_exp]
    <;> ring_nf
  
  have h_log_exp : Real.log (exp x) = x := by
    rw [Real.log_exp]
  
  have h_subst : exp x ^ y = exp (y * x) := by
    rw [h_rpow]
    rw [h_log_exp]
    <;> ring_nf
    <;> simp [Real.exp_mul]
  
  have h_commute : exp x ^ y = exp (x * y) := by
    rw [h_subst]
    have h1 : y * x = x * y := by ring
    rw [h1]
    <;> simp [Real.exp_mul]
  
  rw [h_commute]
