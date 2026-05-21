import Mathlib

lemma integral_cos_two_mul (a b : ℝ) :
    ∫ x in a..b, Real.cos (2 * x) = (Real.sin (2 * b) - Real.sin (2 * a)) := by
  sorry
