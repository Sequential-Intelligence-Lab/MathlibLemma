import Mathlib

lemma Real.rpow_div_intCast (x : ℝ) (y : ℝ) (n : ℤ) :
    x ^ (y / n) = x ^ (y * (n⁻¹ : ℝ)) := by
  sorry
