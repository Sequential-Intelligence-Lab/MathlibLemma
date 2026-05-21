import Mathlib

lemma integral_pow_abs (a b : ℝ) (n : ℕ) :
    (∫ x in a..b, |x|^n) =
      (∫ x in min a b..max a b, |x|^n) := by
  sorry
