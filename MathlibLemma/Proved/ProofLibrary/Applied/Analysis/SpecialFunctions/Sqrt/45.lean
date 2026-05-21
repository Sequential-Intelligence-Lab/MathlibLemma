import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma deriv_sqrt_at_pos {x : ℝ} (hx : 0 < x) :
    deriv Real.sqrt x = 1 / (2 * √x) := by
  have h_main : deriv Real.sqrt x = 1 / (2 * √x) := by
    -- Use the fact that the square root function is differentiable at x > 0 and compute its derivative
    have h₁ : HasDerivAt Real.sqrt (1 / (2 * √x)) x := by
      apply Real.hasDerivAt_sqrt
      <;> linarith
    -- Since the square root function has a derivative at x, we can use the property of the derivative to get the result
    have h₂ : deriv Real.sqrt x = 1 / (2 * √x) := by
      apply HasDerivAt.deriv
      exact h₁
    exact h₂
  
  exact h_main
