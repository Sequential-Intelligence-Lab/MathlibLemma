import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.rpow_inv_natCast (x : ℝ) (n : ℕ) :
    x ^ (n⁻¹ : ℝ) = (x ^ (1 : ℝ)) ^ (n⁻¹ : ℝ) := by
  have h1 : x ^ (1 : ℝ) = x := by
    simp [Real.rpow_one]
    <;>
    norm_num
  
  have h2 : (x ^ (1 : ℝ)) ^ (n⁻¹ : ℝ) = x ^ (n⁻¹ : ℝ) := by
    rw [h1]
    <;>
    simp [Real.rpow_def_of_pos, Real.rpow_def_of_nonneg, Real.log_neg_eq_log]
    <;>
    ring_nf
    <;>
    norm_num
    <;>
    field_simp
    <;>
    ring_nf
    <;>
    norm_num
    <;>
    simp_all [Real.exp_log]
    <;>
    linarith
  
  have h3 : x ^ (n⁻¹ : ℝ) = (x ^ (1 : ℝ)) ^ (n⁻¹ : ℝ) := by
    rw [h2]
    <;>
    simp [h1]
    <;>
    ring_nf
    <;>
    norm_num
  
  exact h3