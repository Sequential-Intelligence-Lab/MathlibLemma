import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma sqrt_comp_pow_two :
    Real.sqrt ∘ (fun x : ℝ => x ^ 2) = fun x => |x| := by
  have h_main : ∀ (x : ℝ), Real.sqrt (x ^ 2) = |x| := by
    intro x
    rw [Real.sqrt_sq_eq_abs]
    <;>
    simp [abs_mul_abs_self]
    <;>
    norm_num
  
  have h_final : Real.sqrt ∘ (fun x : ℝ => x ^ 2) = fun x => |x| := by
    funext x
    have h₁ : Real.sqrt (x ^ 2) = |x| := h_main x
    simp only [Function.comp_apply] at *
    rw [h₁]
    <;>
    simp [abs_mul_abs_self]
    <;>
    norm_num
  
  exact h_final