import Mathlib

lemma Finset.subset_image_iff {α β} [DecidableEq α] [DecidableEq β]
    {f : α → β} {s : Finset α} {t : Finset β} :
    s.image f ⊆ t ↔ ∀ a ∈ s, f a ∈ t := by
  sorry
