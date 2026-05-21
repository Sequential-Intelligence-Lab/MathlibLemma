import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.rpow_div (x : ℝ) (y z : ℝ) :
    x ^ (y / z) = x ^ (y * z⁻¹) := by
  have h_div_eq_mul_inv : (y / z : ℝ) = y * z⁻¹ := by
    field_simp [div_eq_mul_inv]
    <;> ring
    <;> simp_all
    <;> norm_num
    <;> linarith
  
  have h_main : x ^ (y / z) = x ^ (y * z⁻¹) := by
    rw [h_div_eq_mul_inv]
  
  exact h_main