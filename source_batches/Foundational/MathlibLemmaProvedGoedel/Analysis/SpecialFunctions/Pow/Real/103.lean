import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.rpow_one_div (x : ℝ) (y : ℝ) :
    x ^ (1 / y) = x ^ (y⁻¹) := by
  have h : (1 / y : ℝ) = (y⁻¹ : ℝ) := by
    field_simp [inv_eq_one_div]
    <;>
    simp_all [div_eq_mul_inv]
    <;>
    ring_nf
    <;>
    norm_num
  
  have h_main : x ^ (1 / y) = x ^ (y⁻¹) := by
    rw [h]
    <;>
    simp_all [Real.rpow_def_of_pos]
    <;>
    norm_num
    <;>
    ring_nf
    <;>
    simp_all [div_eq_mul_inv]
    <;>
    norm_num
    <;>
    linarith
  
  apply h_main