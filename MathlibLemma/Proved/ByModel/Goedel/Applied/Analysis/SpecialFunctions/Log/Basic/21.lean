import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.log_div_self' {x : ℝ} (hx : x ≠ 0) :
    Real.log (x / x) = 0 := by
  have h₁ : x / x = 1 := by
    field_simp [hx]
    <;>
    ring
  
  have h₂ : Real.log (x / x) = Real.log 1 := by
    rw [h₁]
    <;>
    simp [Real.log_one]
    <;>
    norm_num
  
  have h₃ : Real.log 1 = (0 : ℝ) := by
    norm_num [Real.log_one]
  
  have h₄ : Real.log (x / x) = 0 := by
    rw [h₂, h₃]
  
  exact h₄