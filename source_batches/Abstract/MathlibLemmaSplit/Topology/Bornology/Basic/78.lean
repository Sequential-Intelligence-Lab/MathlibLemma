import Mathlib


variable {α β γ ι κ : Type*}

open Set Filter Bornology
lemma Bornology.isBounded_preimage_Union [Bornology α β]
    {f : α → β} {s : ι → Set β}
    (hf : (cobounded β).comap f ≤ cobounded α)
    (hs : ∀ i, IsBounded (s i)) :
    IsBounded (⋃ i, f ⁻¹' s i) := by
  sorry
