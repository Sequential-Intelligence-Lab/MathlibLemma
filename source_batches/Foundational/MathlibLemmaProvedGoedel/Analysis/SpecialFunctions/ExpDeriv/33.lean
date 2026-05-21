import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

theorem Complex.deriv_const_mul_exp (c : ℂ) :
    deriv (fun z => c * Complex.exp z) = fun z => c * Complex.exp z := by
  have h_main : deriv (fun z : ℂ => c * Complex.exp z) = fun z : ℂ => c * Complex.exp z := by
    funext z
    -- Use the fact that the derivative of a constant times a function is the constant times the derivative of the function
    have h₁ : HasDerivAt (fun z : ℂ => c * Complex.exp z) (c * Complex.exp z) z := by
      -- Apply the constant multiple rule for derivatives
      have h₂ : HasDerivAt (fun z : ℂ => Complex.exp z) (Complex.exp z) z := by
        -- The derivative of exp(z) is exp(z)
        apply Complex.hasDerivAt_exp
      -- Multiply by the constant c
      have h₃ : HasDerivAt (fun z : ℂ => c * Complex.exp z) (c * Complex.exp z) z := by
        convert HasDerivAt.const_mul c h₂ using 1 <;> ring
      exact h₃
    -- Use the fact that the derivative is unique to conclude the proof
    have h₄ : deriv (fun z : ℂ => c * Complex.exp z) z = c * Complex.exp z := by
      apply HasDerivAt.deriv
      exact h₁
    -- Simplify the expression to match the desired form
    simp_all
  -- The main result follows directly from h_main
  exact h_main