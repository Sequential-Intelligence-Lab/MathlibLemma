import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma sqrt_sq_eq_abs (x : ℝ) : √(x ^ 2) = |x| := by
  have h₁ : (|x| : ℝ) ^ 2 = x ^ 2 := by
    cases' le_or_lt 0 x with hx hx
    · -- Case: x ≥ 0
      have h₂ : |x| = x := by
        rw [abs_of_nonneg hx]
      rw [h₂]
      <;> ring_nf
    · -- Case: x < 0
      have h₂ : |x| = -x := by
        rw [abs_of_neg hx]
      rw [h₂]
      <;> ring_nf
      <;> linarith
  
  have h₂ : Real.sqrt (x ^ 2) = |x| := by
    have h₃ : 0 ≤ |x| := abs_nonneg x
    have h₄ : 0 ≤ Real.sqrt (x ^ 2) := Real.sqrt_nonneg (x ^ 2)
    have h₅ : (Real.sqrt (x ^ 2)) ^ 2 = x ^ 2 := by
      rw [Real.sq_sqrt (by positivity)]
    have h₆ : (|x| : ℝ) ^ 2 = x ^ 2 := h₁
    have h₇ : (Real.sqrt (x ^ 2)) ^ 2 = (|x| : ℝ) ^ 2 := by
      rw [h₅, h₆]
    have h₈ : Real.sqrt (x ^ 2) = |x| := by
      -- Use the fact that both sides are non-negative and their squares are equal.
      nlinarith [sq_nonneg (Real.sqrt (x ^ 2) - |x|)]
    exact h₈
  
  rw [h₂]