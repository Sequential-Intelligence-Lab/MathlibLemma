import Mathlib

lemma Real.rpow_inv_intCast (x : ℝ) (n : ℤ) :
    x ^ (n⁻¹ : ℝ) = (x ^ (1 : ℝ)) ^ (n⁻¹ : ℝ) := by
  simpa [Real.rpow_one]
