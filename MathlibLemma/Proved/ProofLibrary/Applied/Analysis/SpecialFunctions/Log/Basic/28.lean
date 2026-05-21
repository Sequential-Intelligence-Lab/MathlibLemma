import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.log_abs_nonpos_iff (x : ℝ) (hx : x ≠ 0) :
    Real.log |x| ≤ 0 ↔ |x| ≤ 1 := by
  have h_abs_pos : 0 < |x| := by
    have h : x ≠ 0 := hx
    have h₁ : 0 < |x| := abs_pos.mpr h
    exact h₁
  
  have h_log_one : Real.log 1 = (0 : ℝ) := by
    norm_num [Real.log_one]
    <;>
    simp_all
  
  have h_main : Real.log |x| ≤ 0 ↔ |x| ≤ 1 := by
    constructor
    · -- Prove the forward direction: if log |x| ≤ 0, then |x| ≤ 1
      intro h
      have h₁ : Real.log |x| ≤ Real.log 1 := by
        rw [h_log_one] at *
        linarith
      -- Use the property of the logarithm function to deduce |x| ≤ 1
      have h₂ : |x| ≤ 1 := by
        by_contra h₃
        -- If |x| > 1, then log |x| > log 1 = 0
        have h₄ : 1 < |x| := by linarith
        have h₅ : Real.log 1 < Real.log |x| := Real.log_lt_log (by norm_num) h₄
        linarith
      exact h₂
    · -- Prove the backward direction: if |x| ≤ 1, then log |x| ≤ 0
      intro h
      have h₁ : Real.log |x| ≤ Real.log 1 := by
        -- Use the property of the logarithm function
        apply Real.log_le_log
        · -- Prove that 0 < |x|
          exact h_abs_pos
        · -- Prove that |x| ≤ 1
          linarith
      -- Since log 1 = 0, we have log |x| ≤ 0
      rw [h_log_one] at h₁
      linarith
  
  exact h_main
