import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma sqrt_pow_two (x : ℝ) :
    √(x ^ 2) = |x| := by
  have h₁ : (|x| : ℝ) ≥ 0 := by
    exact abs_nonneg x
  
  have h₂ : (|x| : ℝ) ^ 2 = x ^ 2 := by
    have h₂₁ : (|x| : ℝ) ^ 2 = x ^ 2 := by
      -- Use the property of absolute values and squares
      cases' le_or_lt 0 x with hx hx
      · -- Case: x ≥ 0
        have h₂₂ : (x : ℝ) ≥ 0 := by exact_mod_cast hx
        have h₂₃ : |(x : ℝ)| = x := abs_of_nonneg h₂₂
        rw [h₂₃]
        <;> ring_nf
        <;> simp [hx]
      · -- Case: x < 0
        have h₂₂ : (x : ℝ) < 0 := by exact_mod_cast hx
        have h₂₃ : |(x : ℝ)| = -x := abs_of_neg h₂₂
        rw [h₂₃]
        <;> ring_nf
        <;> simp [hx]
        <;> nlinarith
    exact h₂₁
  
  have h₃ : Real.sqrt ((|x| : ℝ) ^ 2) = |x| := by
    rw [Real.sqrt_sq (by positivity)]
    <;>
    simp [h₁]
  
  have h₄ : Real.sqrt (x ^ 2) = Real.sqrt ((|x| : ℝ) ^ 2) := by
    have h₄₁ : (x : ℝ) ^ 2 = (|x| : ℝ) ^ 2 := by
      linarith
    rw [h₄₁]
    <;>
    simp [h₂]
  
  have h₅ : Real.sqrt (x ^ 2) = |x| := by
    rw [h₄]
    rw [h₃]
  
  exact h₅
