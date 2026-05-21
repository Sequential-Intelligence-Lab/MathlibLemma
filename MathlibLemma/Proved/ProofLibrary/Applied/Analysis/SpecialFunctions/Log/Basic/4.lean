import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.log_natCast_le_log_natCast {m n : ℕ} (hm : 0 < m) (h : m ≤ n) :
    Real.log (m : ℝ) ≤ Real.log (n : ℝ) := by
  have h₁ : (m : ℝ) ≤ (n : ℝ) := by
    norm_cast
    <;> exact_mod_cast h
  
  have h₂ : 0 < (m : ℝ) := by
    norm_cast
    <;> exact_mod_cast hm
  
  have h₃ : Real.log (m : ℝ) ≤ Real.log (n : ℝ) := by
    have h₄ : (n : ℝ) ≥ (m : ℝ) := by linarith
    have h₅ : 0 < (n : ℝ) := by
      have h₅₁ : (m : ℝ) ≤ (n : ℝ) := h₁
      have h₅₂ : 0 < (m : ℝ) := h₂
      linarith
    -- Use the property of the logarithm function that if x ≤ y and x, y > 0, then log x ≤ log y
    have h₆ : Real.log (m : ℝ) ≤ Real.log (n : ℝ) := Real.log_le_log (by positivity) h₄
    exact h₆
  
  exact h₃
