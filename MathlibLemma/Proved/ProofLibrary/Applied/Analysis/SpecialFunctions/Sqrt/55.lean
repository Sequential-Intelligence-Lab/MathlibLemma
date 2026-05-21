import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma sqrt_sq_le (x : ℝ) :
    (√(x ^ 2)) ≤ |x| := by
  have h₁ : 0 ≤ x ^ 2 := by
    -- Prove that the square of any real number is non-negative.
    exact pow_two_nonneg x
  
  have h₂ : 0 ≤ |x| := by
    -- Prove that the absolute value of any real number is non-negative.
    exact abs_nonneg x
  
  have h₃ : x ^ 2 ≤ (|x|) ^ 2 := by
    -- Prove that x squared is less than or equal to the square of the absolute value of x.
    -- In fact, they are equal, but we only need the inequality here.
    have h₃₁ : (|x|) ^ 2 = x ^ 2 := by
      -- Prove that the square of the absolute value of x is equal to x squared.
      simp [abs_mul_abs_self]
    -- Use the fact that (|x|)^2 = x^2 to show x^2 ≤ (|x|)^2.
    linarith
  
  have h₄ : √(x ^ 2) ≤ |x| := by
    -- Use the property of square roots to show that the square root of x squared is less than or equal to the absolute value of x.
    apply Real.sqrt_le_iff.mpr
    -- Provide the necessary conditions for the square root inequality.
    constructor
    · -- Prove that 0 ≤ |x|.
      exact h₂
    · -- Prove that x^2 ≤ (|x|)^2.
      exact h₃
  
  -- The final result follows directly from the previous step.
  exact h₄
