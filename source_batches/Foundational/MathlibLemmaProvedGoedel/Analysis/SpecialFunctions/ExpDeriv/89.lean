import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

theorem Real.deriv_exp_add (a : ℝ) :
    deriv (fun t => Real.exp (t + a)) = fun t => Real.exp (t + a) := by
  have h_main : ∀ (t : ℝ), deriv (fun t => Real.exp (t + a)) t = Real.exp (t + a) := by
    intro t
    have h₁ : HasDerivAt (fun t : ℝ => t + a) 1 t := by
      -- Prove that the derivative of (fun t => t + a) at t is 1.
      have h₂ : HasDerivAt (fun t : ℝ => t) 1 t := by simpa using (hasDerivAt_id t)
      have h₃ : HasDerivAt (fun t : ℝ => (t : ℝ) + a) 1 t := by
        convert h₂.add_const a using 1 <;> ring
      exact h₃
    have h₂ : HasDerivAt (fun t : ℝ => Real.exp (t + a)) (Real.exp (t + a) * 1) t := by
      -- Apply the chain rule to exp(t + a).
      have h₃ : HasDerivAt (fun t : ℝ => t + a) 1 t := h₁
      have h₄ : HasDerivAt (fun u : ℝ => Real.exp u) (Real.exp (t + a)) (t + a) := by
        simpa using (Real.hasDerivAt_exp (t + a))
      have h₅ : HasDerivAt (fun t : ℝ => Real.exp (t + a)) (Real.exp (t + a) * 1) t := by
        convert h₄.comp t h₃ using 1 <;> ring
      exact h₅
    have h₃ : deriv (fun t : ℝ => Real.exp (t + a)) t = Real.exp (t + a) := by
      -- Simplify the derivative to exp(t + a).
      have h₄ : deriv (fun t : ℝ => Real.exp (t + a)) t = Real.exp (t + a) * 1 := by
        apply HasDerivAt.deriv
        exact h₂
      rw [h₄]
      <;> ring
      <;> simp [Real.exp_ne_zero]
    exact h₃
  
  -- Use the main lemma to prove the final result by function extensionality.
  funext t
  rw [h_main t]
  <;>
  simp [Real.exp_ne_zero]
  <;>
  ring
  <;>
  simp_all [Real.exp_ne_zero]