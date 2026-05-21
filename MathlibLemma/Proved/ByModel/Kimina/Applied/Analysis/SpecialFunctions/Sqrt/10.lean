import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem sqrt_pow_two (x : ℝ) :
    √(x ^ 2) = |x| := by
  have h1 : √(x ^ 2) ≥ 0 := by positivity
  have h2 : (√(x ^ 2)) ^ 2 = x ^ 2 := by
    rw [Real.sq_sqrt]
    positivity
  have h3 : |x| ≥ 0 := abs_nonneg x
  have h4 : (|x| : ℝ) ^ 2 = x ^ 2 := by
    cases le_or_lt 0 x with
    | inl h =>
      have h5 : |x| = x := abs_of_nonneg h
      rw [h5]
    | inr h =>
      have h6 : |x| = -x := abs_of_neg h
      rw [h6]
      all_goals nlinarith
  have h5 : (√(x ^ 2) : ℝ) ^ 2 = (|x| : ℝ) ^ 2 := by
    linarith [h2, h4]
  have h6 : √(x ^ 2) = |x| := by
    nlinarith [abs_nonneg x, h1, h5]
  exact h6