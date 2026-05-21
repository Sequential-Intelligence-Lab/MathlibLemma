import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

theorem Real.exp_involutive_on_log_image :
    Function.LeftInverse Real.log Real.exp := by
  have h_main : ∀ (x : ℝ), Real.log (Real.exp x) = x := by
    intro x
    rw [Real.log_exp]
    <;>
    norm_num
  
  have h_final : Function.LeftInverse Real.log Real.exp := by
    refine' fun x => _
    have h₁ : Real.log (Real.exp x) = x := h_main x
    exact h₁
  
  exact h_final