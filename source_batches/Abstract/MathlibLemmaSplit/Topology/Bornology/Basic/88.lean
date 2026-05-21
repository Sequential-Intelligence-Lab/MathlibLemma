import Mathlib


variable {α β γ ι κ : Type*}

open Set Filter Bornology
lemma Bornology.cobounded_le_iff_isBounded [Bornology α] [Bornology β]
    {f : α → β} :
    (cobounded β).comap f ≤ cobounded α ↔
      ∀ s, IsBounded s → IsBounded (f '' s) := by
  sorry
