import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma integral_id_cube (a b : ℝ) :
    ∫ x in a..b, x^3 = (b^4 - a^4) / 4 := by
  -- Use the Fundamental Theorem of Calculus to evaluate the definite integral.
  -- The antiderivative of x^3 is (x^4) / 4.
  simp [integral_id, pow_succ, mul_add, mul_comm, mul_left_comm, mul_assoc]
  -- Simplify the expression to match the desired form.
  <;> ring
  -- Normalize the expression to ensure it matches the expected result.
  <;> norm_num
  -- Use linear arithmetic to confirm the equality.
  <;> linarith