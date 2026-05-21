import Mathlib


variable {α β γ ι κ : Type*}

open Set Filter Bornology
lemma Bornology.isBounded_image_iUnion_subtype [Bornology α β]
    {f : α → β} {p : ι → Prop} {s : ∀ i, p i → Set α}
    (hf : (cobounded β).comap f ≤ cobounded α)
    (hs : ∀ i hi, IsBounded (s i hi)) :
    IsBounded (f '' ⋃ (i) (hi : p i), s i hi) := by
  sorry
