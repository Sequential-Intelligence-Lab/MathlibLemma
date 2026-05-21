import Mathlib

lemma Real.rpow_div (x : ℝ) (y z : ℝ) :
    x ^ (y / z) = x ^ (y * z⁻¹) := by
  simpa [div_eq_mul_inv]
