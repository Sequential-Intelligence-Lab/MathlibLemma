import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.log_real_toNNReal (x : ℝ) (hx : 0 ≤ x) :
    Real.log (Real.toNNReal x) = Real.log x := by
  have h : (Real.toNNReal x : ℝ) = x := by
    rw [Real.toNNReal_of_nonneg hx]
    <;> simp_all
  
  have h_main : Real.log (Real.toNNReal x) = Real.log x := by
    have h₁ : (Real.toNNReal x : ℝ) = x := h
    -- Use the fact that the logarithm function is applied to both sides of the equality
    have h₂ : Real.log (Real.toNNReal x) = Real.log x := by
      -- Since (Real.toNNReal x : ℝ) = x, we can substitute x for (Real.toNNReal x : ℝ) in the logarithm
      calc
        Real.log (Real.toNNReal x) = Real.log ((Real.toNNReal x : ℝ)) := by
          -- The coercion from ℝ≥0 to ℝ is automatic in this context
          norm_cast
        _ = Real.log x := by
          -- Substitute (Real.toNNReal x : ℝ) with x using the equality h₁
          rw [h₁]
    exact h₂
  
  exact h_main
