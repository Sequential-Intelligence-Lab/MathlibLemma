import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.sqrt_eq_rpow_two_inv (x : ℝ) (hx : 0 ≤ x) : √x = x ^ (2⁻¹ : ℝ) := by
  have h₁ : √x = x ^ (1 / 2 : ℝ) := by
    rw [Real.sqrt_eq_rpow]
    <;>
    norm_num
    <;>
    linarith
  
  have h₂ : (1 / 2 : ℝ) = (2⁻¹ : ℝ) := by
    norm_num [Real.rpow_def_of_pos]
    <;>
    simp_all [Real.exp_neg]
    <;>
    field_simp
    <;>
    ring_nf
    <;>
    norm_num
  
  have h₃ : √x = x ^ (2⁻¹ : ℝ) := by
    rw [h₁]
    rw [h₂]
    <;>
    simp_all [Real.rpow_def_of_pos]
    <;>
    norm_num
    <;>
    linarith
  
  apply h₃