import Mathlib

lemma Finset.preimage_subset_iff {α β} [DecidableEq α] [DecidableEq β]
    {f : α → β} {s : Finset β} {t : Finset α} :
    t ⊆ s.preimage f (by intro; simp) ↔ ∀ a ∈ t, f a ∈ s := by
  sorry
