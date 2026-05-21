import Mathlib

lemma integral_sin_mul (a b c : ℝ) :
    ∫ x in a..b, Real.sin (c * x) = (Real.cos (c * a) - Real.cos (c * b)) / c := by
  sorry
