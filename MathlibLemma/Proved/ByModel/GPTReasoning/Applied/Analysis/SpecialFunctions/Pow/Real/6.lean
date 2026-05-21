import Mathlib

lemma Real.rpow_mul_comm {x y z : ℝ} (hx : 0 ≤ x) :
    x ^ (y * z) = x ^ (z * y) := by
  -- The hypothesis `hx` is not needed for this equality.
  -- We just use commutativity of multiplication in the exponent.
  simpa [mul_comm]