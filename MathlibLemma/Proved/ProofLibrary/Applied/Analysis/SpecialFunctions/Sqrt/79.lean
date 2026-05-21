import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma sqrt_comp_sq (f : ℝ → ℝ) :
    (fun x => √(f x ^ 2)) = fun x => |f x| := by
  have h_main : ∀ (y : ℝ), Real.sqrt (y ^ 2) = |y| := by
    intro y
    rw [Real.sqrt_sq_eq_abs]
    <;>
    simp [abs_mul_abs_self]
    <;>
    linarith [abs_nonneg y]
  
  have h_function_eq : (fun x => √(f x ^ 2)) = fun x => |f x| := by
    funext x
    have h₁ : Real.sqrt (f x ^ 2) = |f x| := h_main (f x)
    rw [h₁]
  
  apply h_function_eq
