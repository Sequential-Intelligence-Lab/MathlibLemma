import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.rpow_inv_intCast (x : ℝ) (n : ℤ) :
    x ^ (n⁻¹ : ℝ) = (x ^ (1 : ℝ)) ^ (n⁻¹ : ℝ) := by
  have h : x ^ (1 : ℝ) = x := by
    simp [Real.rpow_one]
    <;>
    norm_num
    <;>
    simp_all [Real.rpow_one]
    <;>
    norm_num
    <;>
    linarith
  
  have h_main : x ^ (n⁻¹ : ℝ) = (x ^ (1 : ℝ)) ^ (n⁻¹ : ℝ) := by
    rw [h]
    <;>
    simp [Real.rpow_mul, Real.rpow_one]
    <;>
    norm_cast
    <;>
    field_simp
    <;>
    ring_nf
    <;>
    simp_all [Real.rpow_one]
    <;>
    norm_num
    <;>
    linarith
  
  exact h_main