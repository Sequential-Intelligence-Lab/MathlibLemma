import Mathlib

lemma integral_mul_const (a b c : ℝ) (f : ℝ → ℝ)
    (hf : IntervalIntegrable f volume a b) :
    ∫ x in a..b, f x * c = (∫ x in a..b, f x) * c := by
  sorry
