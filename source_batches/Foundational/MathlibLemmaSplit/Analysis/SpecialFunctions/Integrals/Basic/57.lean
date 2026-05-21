import Mathlib

lemma integral_nonpos_of_nonpos (a b : ℝ) (f : ℝ → ℝ)
    (hf : IntervalIntegrable f volume a b)
    (hnonpos : ∀ x ∈ Set.Icc a b, f x ≤ 0) :
    ∫ x in a..b, f x ≤ 0 := by
  sorry
