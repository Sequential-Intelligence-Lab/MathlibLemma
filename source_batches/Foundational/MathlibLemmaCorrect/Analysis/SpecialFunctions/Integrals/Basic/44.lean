import Mathlib

lemma integral_neg (a b : ℝ) (f : ℝ → ℝ)
    (hf : IntervalIntegrable f volume a b) :
    ∫ x in a..b, - f x = - ∫ x in a..b, f x := by
  sorry
