import Mathlib


variable {α β γ ι κ : Type*}

open Set Filter Bornology
lemma Bornology.isBounded_image_Union [Bornology α β]
    {f : α → β} {s : ι → Set α}
    (hf : (cobounded β).comap f ≤ cobounded α)
    (hs : ∀ i, IsBounded (s i)) :
    IsBounded (f '' ⋃ i, s i) := by
  sorry
