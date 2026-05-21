import Mathlib

lemma integral_even_function (a : ℝ) (f : ℝ → ℝ)
    (hf : ∀ x, f (-x) = f x)
    (hint : IntervalIntegrable f volume (-a) a) :
    ∫ x in -a..a, f x = 2 * ∫ x in 0..a, f x := by
  sorry
