import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma sqrt_div_self (x : ℝ) (hx : 0 < x) :
    √x / √x = 1 := by
  -- Use the property that the square root of a number divided by itself is 1, given that the number is positive.
  rw [div_eq_mul_inv]
  -- Simplify the expression by multiplying the square root of x by the inverse of the square root of x.
  field_simp [hx]
  -- Normalize the expression to confirm that it simplifies to 1.
  <;> ring_nf
  -- Use linear arithmetic to confirm that the expression is indeed 1.
  <;> linarith
