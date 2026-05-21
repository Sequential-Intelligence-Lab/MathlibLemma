import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma sqrt_inv_sq (x : ℝ) :
    √(x⁻¹ ^ 2) = |x|⁻¹ := by
  have h₁ : √(x⁻¹ ^ 2) = |x⁻¹| := by
    rw [Real.sqrt_sq_eq_abs]
    <;>
    simp [abs_mul_abs_self]
  
  have h₂ : |x⁻¹| = |x|⁻¹ := by
    -- Use the property of absolute values and inverses
    rw [abs_inv]
    <;>
    simp [abs_mul_abs_self]
  
  have h₃ : √(x⁻¹ ^ 2) = |x|⁻¹ := by
    rw [h₁, h₂]
  
  exact h₃