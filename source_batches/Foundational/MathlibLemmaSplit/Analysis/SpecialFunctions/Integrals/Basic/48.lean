import Mathlib

lemma integral_id_abs (a b : ℝ) :
    ∫ x in a..b, |x| = ∫ x in min a b..max a b, |x| := by
  sorry
