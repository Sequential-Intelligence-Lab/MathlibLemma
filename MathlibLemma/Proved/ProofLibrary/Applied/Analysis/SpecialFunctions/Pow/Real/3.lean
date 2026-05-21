import Mathlib

lemma Real.sqrt_eq_rpow_two_inv (x : ℝ) (hx : 0 ≤ x) : √x = x ^ (2⁻¹ : ℝ) := by
  simpa [Real.sqrt_eq_rpow]
