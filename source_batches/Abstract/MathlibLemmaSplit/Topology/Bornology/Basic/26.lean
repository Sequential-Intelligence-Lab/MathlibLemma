import Mathlib


variable {α β γ ι κ : Type*}

open Set Filter Bornology
lemma Bornology.isBounded_image_injective [Bornology α] [Bornology β]
    {f : α → β} (hf : Function.Injective f)
    (hcomap : (cobounded β).comap f ≤ cobounded α) {s : Set α} :
    IsBounded (f '' s) ↔ IsBounded s := by
  sorry
