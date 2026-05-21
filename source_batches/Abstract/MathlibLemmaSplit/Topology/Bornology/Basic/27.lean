import Mathlib


variable {α β γ ι κ : Type*}

open Set Filter Bornology
lemma Bornology.isCobounded_preimage_injective [Bornology α] [Bornology β]
    {f : α → β} (hf : Function.Injective f)
    (hmap : cobounded α ≤ (cobounded β).comap f) {s : Set β} :
    IsCobounded (f ⁻¹' s) ↔ IsCobounded s := by
  sorry
