import Mathlib


variable {α β γ ι κ : Type*}

open Set Filter Bornology
lemma Bornology.isBounded_preimage_iUnion_subtype [Bornology α β]
    {f : α → β} {p : ι → Prop} {s : ∀ i, p i → Set β}
    (hf : (cobounded β).comap f ≤ cobounded α)
    (hs : ∀ i hi, IsBounded (s i hi)) :
    IsBounded (⋃ (i) (hi : p i), f ⁻¹' s i hi) := by
  sorry
