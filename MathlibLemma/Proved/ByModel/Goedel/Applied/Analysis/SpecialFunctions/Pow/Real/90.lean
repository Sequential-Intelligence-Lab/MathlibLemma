import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.rpow_log_rpow' (x y : ℝ) (hx : 0 < x) (hy : y ≠ 0) :
    (x ^ y) ^ (y⁻¹) = x := by
  have h₁ : (x ^ y) ^ (y⁻¹) = x ^ (y * y⁻¹) := by
    have h₁₀ : 0 ≤ x := by linarith
    -- Use the power multiplication rule for real numbers
    rw [← Real.rpow_mul (by linarith : 0 ≤ x)]
    <;> ring_nf
    <;> field_simp [hy]
    <;> ring_nf
  
  have h₂ : y * y⁻¹ = 1 := by
    field_simp [hy]
    <;>
    ring_nf
    <;>
    simp_all
  
  have h₃ : x ^ (y * y⁻¹) = x ^ (1 : ℝ) := by
    rw [h₂]
    <;>
    simp [Real.rpow_one]
  
  have h₄ : x ^ (1 : ℝ) = x := by
    simp [Real.rpow_one]
  
  have h₅ : (x ^ y) ^ (y⁻¹) = x := by
    calc
      (x ^ y) ^ (y⁻¹) = x ^ (y * y⁻¹) := h₁
      _ = x ^ (1 : ℝ) := by rw [h₃]
      _ = x := by rw [h₄]
  
  rw [h₅]
  <;>
  simp_all