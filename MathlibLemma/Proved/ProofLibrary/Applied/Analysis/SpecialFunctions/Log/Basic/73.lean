import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.continuousAt_log_abs {x : ℝ} (hx : x ≠ 0) :
    ContinuousAt (fun t => Real.log |t|) x := by
  have h₁ : ContinuousAt (fun t : ℝ => |t|) x := by
    exact continuousAt_id.abs
  
  have h₂ : (|x| : ℝ) > 0 := by
    have h₂₁ : x ≠ 0 := hx
    have h₂₂ : |x| > 0 := abs_pos.mpr h₂₁
    exact h₂₂
  
  have h₃ : ContinuousAt (fun t => Real.log |t|) x := by
    have h₄ : ContinuousAt (fun t : ℝ => |t|) x := h₁
    have h₅ : (|x| : ℝ) > 0 := h₂
    -- Use the fact that the logarithm is continuous at positive real numbers and the absolute value is continuous at x
    have h₆ : ContinuousAt (fun t : ℝ => Real.log (|t|)) x := by
      -- Apply the chain rule for continuous functions
      apply ContinuousAt.log h₄
      -- Show that the absolute value of x is positive
      <;> simp_all [abs_pos]
      <;> norm_num
      <;> linarith
    exact h₆
  
  exact h₃
