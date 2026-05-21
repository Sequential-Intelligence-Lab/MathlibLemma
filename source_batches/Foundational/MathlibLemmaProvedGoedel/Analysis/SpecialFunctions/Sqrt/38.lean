import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma sqrt_real_mul_self_nonneg {x : ℝ} (hx : 0 ≤ x) :
    Real.sqrt (x * x) = x := by
  have h₁ : x * x = x ^ 2 := by
    ring
    <;>
    simp [pow_two]
    <;>
    ring
  
  have h₂ : Real.sqrt (x * x) = Real.sqrt (x ^ 2) := by
    rw [h₁]
    <;>
    simp [pow_two]
    <;>
    ring_nf
  
  have h₃ : Real.sqrt (x ^ 2) = x := by
    rw [Real.sqrt_sq hx]
  
  have h_main : Real.sqrt (x * x) = x := by
    rw [h₂]
    rw [h₃]
  
  exact h_main