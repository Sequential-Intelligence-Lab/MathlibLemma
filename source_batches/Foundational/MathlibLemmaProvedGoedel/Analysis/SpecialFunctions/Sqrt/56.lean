import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma sqrt_sq_ge (x : ℝ) :
    |x| ≤ √(x ^ 2) := by
  have h_abs_nonneg : 0 ≤ |x| := by
    exact abs_nonneg x
  
  have h_sq_abs_le : (|x|) ^ 2 ≤ x ^ 2 := by
    have h₁ : (|x|) ^ 2 = x ^ 2 := by
      simp [sq_abs]
    rw [h₁]
    <;>
    linarith
  
  have h_main : |x| ≤ √(x ^ 2) := by
    have h₁ : 0 ≤ x ^ 2 := by positivity
    -- Use the fact that the square of the absolute value is less than or equal to x squared
    -- and the property of square roots to conclude the inequality.
    have h₂ : |x| ≤ Real.sqrt (x ^ 2) := by
      apply Real.le_sqrt_of_sq_le
      <;>
      (try norm_num) <;>
      (try linarith) <;>
      (try nlinarith [abs_mul_abs_self x]) <;>
      (try simp_all [sq_abs]) <;>
      (try nlinarith)
      <;>
      nlinarith [abs_nonneg x, abs_mul_abs_self x]
    exact h₂
  
  exact h_main