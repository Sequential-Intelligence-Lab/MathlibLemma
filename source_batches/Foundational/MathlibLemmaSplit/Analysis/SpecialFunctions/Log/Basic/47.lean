import Mathlib

lemma Real.log_sum_le {α : Type*} (s : Finset α) (f : α → ℝ)
    (hpos : ∀ a ∈ s, 0 < f a) :
    Real.log (∑ a in s, f a) ≤
      Real.log (s.card) + Real.log (∏ a in s, f a) := by
  sorry
