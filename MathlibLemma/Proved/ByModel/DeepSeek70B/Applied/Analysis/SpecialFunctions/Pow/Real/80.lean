import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.rpow_sub_sub {x : ℝ} (hx : 0 < x) (y z : ℝ) :
    x ^ (y - z) = x ^ y / x ^ z := by
  -- Use the property of real power subtraction
  rw [Real.rpow_sub hx, div_eq_mul_inv]
  -- Simplify the expression using associativity and commutativity of multiplication
  <;> simp_all [mul_assoc, mul_comm, mul_left_comm]