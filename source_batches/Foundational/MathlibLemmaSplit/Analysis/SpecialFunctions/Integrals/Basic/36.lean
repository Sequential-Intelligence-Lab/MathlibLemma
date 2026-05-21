import Mathlib

lemma integral_sin_two_mul (a b : ℝ) :
    ∫ x in a..b, Real.sin (2 * x) = Real.cos (2 * a) - Real.cos (2 * b) := by
  sorry
