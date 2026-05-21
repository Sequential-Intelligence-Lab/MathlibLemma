import Mathlib


variable {α β γ ι κ : Type*}

open Set Filter Bornology
lemma Bornology.isBounded_image_iff [Bornology α] [Bornology β] {f : α → β}
    (h : (cobounded β).comap f ≤ cobounded α) {s : Set α} :
    IsBounded (f '' s) ↔ ∃ t ⊆ s, IsBounded t ∧ f '' s ⊆ f '' t := by
  sorry
