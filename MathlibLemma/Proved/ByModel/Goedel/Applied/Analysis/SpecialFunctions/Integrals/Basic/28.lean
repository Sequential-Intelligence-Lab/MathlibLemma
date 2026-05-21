import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma integral_cos_add (a b c : ℝ) :
    ∫ x in a..b, Real.cos (x + c) = Real.sin (b + c) - Real.sin (a + c) := by
  have h_main : ∫ x in a..b, Real.cos (x + c) = Real.sin (b + c) - Real.sin (a + c) := by
    have h₁ : (∫ x in a..b, Real.cos (x + c)) = Real.sin (b + c) - Real.sin (a + c) := by
      -- Use the fundamental theorem of calculus to evaluate the integral
      have h₂ : ∫ x in a..b, Real.cos (x + c) = Real.sin (b + c) - Real.sin (a + c) := by
        -- Use the fact that the antiderivative of cos(x + c) is sin(x + c)
        rw [intervalIntegral.integral_comp_add_right (fun x => Real.cos x)]
        <;> simp [Real.sin_add, Real.cos_add]
        <;> ring_nf
        <;> norm_num
        <;> linarith [Real.cos_le_one (a + c), Real.cos_le_one (b + c), Real.sin_le_one (a + c), Real.sin_le_one (b + c)]
      exact h₂
    exact h₁
  
  exact h_main