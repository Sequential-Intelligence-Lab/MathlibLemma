import Mathlib

lemma integral_const_mul (a b c : ℝ) (f : ℝ → ℝ)
    (hf : IntervalIntegrable f volume a b) :
    ∫ x in a..b, c * f x = c * ∫ x in a..b, f x := by
  sorry
