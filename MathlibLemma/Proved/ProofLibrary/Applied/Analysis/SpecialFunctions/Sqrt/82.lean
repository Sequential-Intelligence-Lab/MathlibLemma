import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma sqrt_add_sq (x y : ℝ) (hx : 0 ≤ x) :
    √(x + y ^ 2) ^ 2 = x + y ^ 2 := by
  have h₁ : 0 ≤ x + y ^ 2 := by
    -- Prove that x + y² is non-negative using the non-negativity of x and y²
    have h₁₁ : 0 ≤ y ^ 2 := by nlinarith
    nlinarith
  
  have h₂ : √(x + y ^ 2) ^ 2 = x + y ^ 2 := by
    -- Use the property of square roots for non-negative numbers
    rw [Real.sq_sqrt]
    <;> linarith
  
  apply h₂
