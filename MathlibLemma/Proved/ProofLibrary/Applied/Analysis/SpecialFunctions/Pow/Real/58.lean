import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.log_rpow_base (a x : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) :
    Real.logb a (a ^ x) = x := by
  have h_log_pow : Real.log (a ^ x) = x * Real.log a := by
    rw [Real.log_rpow ha]
    <;>
    ring
  
  have h_log_a_ne_zero : Real.log a ≠ 0 := by
    have h₁ : a ≠ 1 := ha1
    have h₂ : 0 < a := ha
    have h₃ : Real.log a ≠ 0 := by
      intro h
      have h₄ : Real.log a = 0 := h
      have h₅ : a = 1 := by
        apply Real.log_injOn_pos (Set.mem_Ioi.mpr h₂) (Set.mem_Ioi.mpr (by norm_num : (0 : ℝ) < 1))
        rw [h₄]
        norm_num
      contradiction
    exact h₃
  
  have h_main : Real.logb a (a ^ x) = x := by
    have h₁ : Real.logb a (a ^ x) = Real.log (a ^ x) / Real.log a := by
      rw [Real.logb]
      <;>
      field_simp [Real.log_ne_zero_of_pos_of_ne_one ha ha1]
    rw [h₁]
    rw [h_log_pow]
    field_simp [h_log_a_ne_zero]
    <;>
    ring
    <;>
    field_simp [h_log_a_ne_zero]
    <;>
    linarith
  
  exact h_main
