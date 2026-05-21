import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.rpow_injOn_Ioi (x : ℝ) (hx0 : 0 < x) (hx1 : x ≠ 1) :
    Set.InjOn (fun y : ℝ => x ^ y) (Set.Ioi 0) := by
  have h_main : ∀ (y₁ y₂ : ℝ), y₁ ∈ Set.Ioi (0 : ℝ) → y₂ ∈ Set.Ioi (0 : ℝ) → x ^ y₁ = x ^ y₂ → y₁ = y₂ := by
    intro y₁ y₂ hy₁ hy₂ h
    have h₁ : 0 < y₁ := by exact Set.mem_Ioi.mp hy₁
    have h₂ : 0 < y₂ := by exact Set.mem_Ioi.mp hy₂
    have h₃ : x > 0 := hx0
    have h₄ : Real.log (x ^ y₁) = Real.log (x ^ y₂) := by rw [h]
    have h₅ : y₁ * Real.log x = y₂ * Real.log x := by
      have h₅₁ : Real.log (x ^ y₁) = y₁ * Real.log x := by
        rw [Real.log_rpow (by linarith)]
      have h₅₂ : Real.log (x ^ y₂) = y₂ * Real.log x := by
        rw [Real.log_rpow (by linarith)]
      linarith
    have h₆ : Real.log x ≠ 0 := by
      have h₆₁ : x ≠ 1 := hx1
      have h₆₂ : Real.log x ≠ 0 := by
        intro h₆₃
        have h₆₄ : Real.log x = 0 := h₆₃
        have h₆₅ : Real.log x = Real.log 1 := by
          rw [h₆₄]
          <;> norm_num [Real.log_one]
        have h₆₆ : x = 1 := by
          apply Real.log_injOn_pos (Set.mem_Ioi.mpr hx0) (Set.mem_Ioi.mpr (by norm_num))
          linarith
        contradiction
      exact h₆₂
    have h₇ : y₁ = y₂ := by
      apply mul_left_cancel₀ h₆
      linarith
    exact h₇
  
  have h_final : Set.InjOn (fun y : ℝ => x ^ y) (Set.Ioi 0) := by
    refine' fun y₁ hy₁ y₂ hy₂ h => _
    have h₁ : y₁ = y₂ := h_main y₁ y₂ hy₁ hy₂ h
    exact h₁
  
  exact h_final
