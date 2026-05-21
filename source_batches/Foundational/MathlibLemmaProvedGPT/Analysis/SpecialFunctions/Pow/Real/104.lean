import Mathlib

lemma Real.rpow_div (x : ℝ) (y z : ℝ) :
    x ^ (y / z) = x ^ (y * z⁻¹) := by
  -- This is just the field identity y / z = y * z⁻¹ on the exponent.
  simpa [div_eq_mul_inv]