import Mathlib

lemma Finset.image_subset_iff {α β} [DecidableEq α]
    {f : α → β} {s : Finset α} {t : Finset β} :
    s.image f ⊆ t ↔ ∀ a ∈ s, f a ∈ t := by
  sorry
