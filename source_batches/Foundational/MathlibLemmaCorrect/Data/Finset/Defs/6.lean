import Mathlib

lemma Finset.eq_of_subset_of_card_le {α} [DecidableEq α] {s t : Finset α}
    (h₁ : s ⊆ t) (h₂ : t.card ≤ s.card) : s = t := by
  sorry
