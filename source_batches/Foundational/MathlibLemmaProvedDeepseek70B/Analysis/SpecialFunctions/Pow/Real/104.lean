import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.rpow_div (x : ℝ) (y z : ℝ) :
    x ^ (y / z) = x ^ (y * z⁻¹) := by
  -- Use the property that division is the same as multiplication by the inverse
  rw [div_eq_mul_inv]
  -- Simplify the expression using the properties of real number exponentiation
  <;> simp [rpow_mul]
  -- Normalize the expression to ensure it matches the desired form
  <;> ring_nf
  -- Simplify all to ensure the proof is complete
  <;> simp_all