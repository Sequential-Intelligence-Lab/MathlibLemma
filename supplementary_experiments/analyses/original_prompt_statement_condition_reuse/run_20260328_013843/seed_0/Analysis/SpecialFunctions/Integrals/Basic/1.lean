import Mathlib

open Real

lemma integral_id_cube (a b : ℝ) :
    ∫ x in a..b, x^3 = (b^4 - a^4) / 4 := by
  sorry