import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma integral_sin_shift_pi (a b : ℝ) :
    ∫ x in a..b, Real.sin (x + Real.pi) = - ∫ x in a..b, Real.sin x := by
  have h_main : ∫ x in a..b, Real.sin (x + Real.pi) = ∫ x in a..b, (-Real.sin x) := by
    have h₁ : (∫ x in a..b, Real.sin (x + Real.pi)) = ∫ x in a..b, (-Real.sin x) := by
      -- Use the fact that sin(x + π) = -sin(x) to rewrite the integral
      have h₂ : ∀ x : ℝ, Real.sin (x + Real.pi) = -Real.sin x := by
        intro x
        rw [Real.sin_add]
        simp [Real.sin_pi, Real.cos_pi]
        <;> ring_nf
        <;> linarith [Real.sin_le_one x, Real.cos_le_one x]
      -- Apply the function equality to the integral
      calc
        (∫ x in a..b, Real.sin (x + Real.pi)) = ∫ x in a..b, (-Real.sin x) := by
          -- Use the fact that the integrands are equal
          congr
          ext x
          rw [h₂ x]
        _ = ∫ x in a..b, (-Real.sin x) := by rfl
    exact h₁
  
  have h_final : ∫ x in a..b, Real.sin (x + Real.pi) = - ∫ x in a..b, Real.sin x := by
    calc
      (∫ x in a..b, Real.sin (x + Real.pi)) = ∫ x in a..b, (-Real.sin x) := h_main
      _ = -∫ x in a..b, Real.sin x := by
        -- Use the linearity of the integral to factor out the constant -1
        have h₂ : ∫ x in a..b, (-Real.sin x) = -∫ x in a..b, Real.sin x := by
          -- Use the property of integrals that ∫ (-f(x)) dx = -∫ f(x) dx
          rw [intervalIntegral.integral_neg]
          <;>
          simp [intervalIntegral.integral_sin]
          <;>
          ring_nf
          <;>
          norm_num
        rw [h₂]
  
  apply h_final