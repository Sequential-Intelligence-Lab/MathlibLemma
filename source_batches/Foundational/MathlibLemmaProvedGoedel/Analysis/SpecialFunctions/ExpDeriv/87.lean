import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

theorem Real.deriv_const_mul_exp (c : ℝ) :
    deriv (fun t => c * Real.exp t) = fun t => c * Real.exp t := by
  have h_main : deriv (fun t : ℝ => c * Real.exp t) = fun t : ℝ => c * Real.exp t := by
    funext t
    have h₁ : HasDerivAt (fun t : ℝ => c * Real.exp t) (c * Real.exp t) t := by
      -- Apply the constant multiple rule for derivatives
      have h₂ : HasDerivAt (fun t : ℝ => Real.exp t) (Real.exp t) t := Real.hasDerivAt_exp t
      have h₃ : HasDerivAt (fun t : ℝ => c * Real.exp t) (c * Real.exp t) t := by
        convert HasDerivAt.const_mul c h₂ using 1 <;> ring
      exact h₃
    -- Use the fact that the derivative is unique to conclude the proof
    have h₄ : deriv (fun t : ℝ => c * Real.exp t) t = c * Real.exp t := by
      apply HasDerivAt.deriv
      exact h₁
    rw [h₄]
  exact h_main