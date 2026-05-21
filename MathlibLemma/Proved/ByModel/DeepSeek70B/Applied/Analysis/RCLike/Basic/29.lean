import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma RCLike.normSq_real (x : ℝ) :
    RCLike.normSq (x : ℝ) = x * x := by
  -- Use the definition of normSq for real numbers, which is the squared absolute value.
  simp [RCLike.normSq, abs_mul, mul_comm, mul_assoc, mul_left_comm]
  -- Simplify the expression using properties of multiplication and absolute value.
  <;> ring
  -- Further simplify the expression using algebraic identities.
  <;> simp [abs_mul, mul_comm, mul_assoc, mul_left_comm]
  -- Final simplification to confirm the result.
  <;> ring