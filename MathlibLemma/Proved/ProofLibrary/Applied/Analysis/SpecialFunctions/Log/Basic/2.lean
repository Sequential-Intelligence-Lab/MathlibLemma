import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.log_natCast_mul (m n : ℕ) (hm : m ≠ 0) (hn : n ≠ 0) :
    Real.log (m * n : ℝ) = Real.log (m : ℝ) + Real.log (n : ℝ) := by
  have h₁ : (m : ℝ) > 0 := by
    norm_cast
    <;> positivity
  
  have h₂ : (n : ℝ) > 0 := by
    norm_cast
    <;> positivity
  
  have h₃ : Real.log (m * n : ℝ) = Real.log (m : ℝ) + Real.log (n : ℝ) := by
    have h₄ : (m * n : ℝ) = (m : ℝ) * (n : ℝ) := by
      norm_cast
      <;> ring_nf
    rw [h₄]
    -- Use the logarithm property for positive real numbers
    have h₅ : Real.log ((m : ℝ) * (n : ℝ)) = Real.log (m : ℝ) + Real.log (n : ℝ) := by
      -- Apply the logarithm multiplication rule
      rw [Real.log_mul (by positivity) (by positivity)]
    rw [h₅]
  
  apply h₃
