import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma sqrt_mul_self_cancel (x : ℝ) (hx : 0 ≤ x) :
    √x * √x = x := by
  have h₁ : √x * √x = (√x) ^ 2 := by
    ring
    <;>
    simp [pow_two]
    <;>
    ring
  
  have h₂ : (√x) ^ 2 = x := by
    rw [Real.sq_sqrt] <;>
    linarith
  
  have h₃ : √x * √x = x := by
    rw [h₁]
    rw [h₂]
    <;>
    linarith
  
  exact h₃
