import Mathlib

lemma Finset.image_subset_iff_subset_preimage {α β} [DecidableEq α] [DecidableEq β]
    {f : α → β} {s : Finset α} {t : Finset β} :
    s.image f ⊆ t ↔ s ⊆ t.preimage f (by intro; simp) := by
  sorry
