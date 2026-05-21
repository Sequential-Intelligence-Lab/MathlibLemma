import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma sqrt_pow (x : ℝ) (n : ℕ) (hx : 0 ≤ x) :
    √(x ^ (2 * n)) = x ^ n := by
  -- We know that the square root of a non-negative number is non-negative.
  have h : 0 ≤ x ^ (2 * n) := by positivity
  -- Use the property of square roots and exponents to simplify the expression.
  rw [sqrt_eq_iff_mul_self_eq] <;> simp_all [pow_mul, pow_two]
  -- Simplify the expression using algebraic properties.
  <;> ring
  -- Ensure all arithmetic operations are valid under the given conditions.
  <;> linarith