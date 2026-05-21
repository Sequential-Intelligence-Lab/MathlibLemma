import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.rpow_inv_two (x : ℝ) (hx : 0 ≤ x) : x ^ (2⁻¹ : ℝ) = √x := by
  have h_exponent : (2⁻¹ : ℝ) = (1 / 2 : ℝ) := by
    norm_num
    <;>
    simp_all [Real.sqrt_eq_iff_sq_eq]
    <;>
    norm_num
    <;>
    linarith
  
  have h_rpow : x ^ (2⁻¹ : ℝ) = x ^ (1 / 2 : ℝ) := by
    rw [h_exponent]
    <;>
    simp_all [Real.sqrt_eq_iff_sq_eq]
    <;>
    norm_num
    <;>
    linarith
  
  have h_sqrt : x ^ (1 / 2 : ℝ) = √x := by
    have h₁ : √x = x ^ (1 / 2 : ℝ) := by
      rw [Real.sqrt_eq_rpow]
      <;>
      simp_all [Real.sqrt_eq_iff_sq_eq]
      <;>
      norm_num
      <;>
      linarith
    -- Use the symmetry of equality to get the desired form
    linarith
  
  have h_main : x ^ (2⁻¹ : ℝ) = √x := by
    rw [h_rpow]
    rw [h_sqrt]
    <;>
    simp_all [Real.sqrt_eq_iff_sq_eq]
    <;>
    norm_num
    <;>
    linarith
  
  apply h_main
