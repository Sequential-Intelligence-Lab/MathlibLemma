import Mathlib

lemma Real.rpow_one_div (x : ℝ) (y : ℝ) :
    x ^ (1 / y) = x ^ (y⁻¹) := by
  simpa [one_div]
