import Mathlib

lemma integral_cos_mul (a b c : ℝ) :
    ∫ x in a..b, Real.cos (c * x) = (Real.sin (c * b) - Real.sin (c * a)) / c := by
  sorry
