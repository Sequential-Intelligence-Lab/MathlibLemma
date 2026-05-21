import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.rpow_inv_natCast (x : ℝ) (n : ℕ) :
    x ^ (n⁻¹ : ℝ) = (x ^ (1 : ℝ)) ^ (n⁻¹ : ℝ) := by
  -- Handle the case where n is zero by simplifying the expression.
  by_cases h : n = 0
  · simp_all -- Simplify the expression using the assumption that n = 0.
  -- For non-zero n, simplify the expression using properties of real number powers.
  simp_all [ne_eq, Nat.cast_eq_zero, inv_eq_zero]
  -- Normalize the expression using ring operations.
  <;> ring_nf
  -- Simplify the expression using specific algebraic rules and properties.
  <;> simp_all [Real.rpow_def_of_pos, mul_comm]
  -- Normalize the expression again to achieve the final simplified form.
  <;> ring_nf