import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

theorem Real.deriv_exp_mul (c : ℝ) :
    deriv (fun t => Real.exp (c * t)) = fun t => c * Real.exp (c * t) := by
  have h_main : ∀ (t : ℝ), deriv (fun t => Real.exp (c * t)) t = c * Real.exp (c * t) := by
    intro t
    -- Use the chain rule to find the derivative of exp(c * t)
    have h₁ : HasDerivAt (fun t : ℝ => Real.exp (c * t)) (c * Real.exp (c * t)) t := by
      -- The derivative of c * t is c
      have h₂ : HasDerivAt (fun t : ℝ => c * t) c t := by
        simpa using (hasDerivAt_id t).const_mul c
      -- Apply the chain rule: the derivative of exp(c * t) is exp(c * t) * c
      have h₃ : HasDerivAt (fun t : ℝ => Real.exp (c * t)) (Real.exp (c * t) * c) t := by
        have h₄ : HasDerivAt (fun t : ℝ => c * t) c t := h₂
        have h₅ : HasDerivAt (fun x : ℝ => Real.exp x) (Real.exp (c * t)) (c * t) := by
          simpa using Real.hasDerivAt_exp (c * t)
        have h₆ : HasDerivAt (fun t : ℝ => Real.exp (c * t)) (Real.exp (c * t) * c) t := by
          -- Apply the chain rule
          have h₇ : HasDerivAt (fun t : ℝ => c * t) c t := h₂
          have h₈ : HasDerivAt (fun x : ℝ => Real.exp x) (Real.exp (c * t)) (c * t) := h₅
          -- Use the chain rule to combine the derivatives
          have h₉ : HasDerivAt (fun t : ℝ => Real.exp (c * t)) (Real.exp (c * t) * c) t := by
            apply HasDerivAt.comp t h₈ h₇
          exact h₉
        exact h₆
      -- Simplify the expression to match the desired form
      convert h₃ using 1 <;> ring
    -- Use the fact that the derivative exists to get the result
    have h₂ : deriv (fun t : ℝ => Real.exp (c * t)) t = c * Real.exp (c * t) := by
      apply HasDerivAt.deriv
      exact h₁
    exact h₂
  
  have h_final : deriv (fun t => Real.exp (c * t)) = fun t => c * Real.exp (c * t) := by
    funext t
    rw [h_main t]
  
  exact h_final
