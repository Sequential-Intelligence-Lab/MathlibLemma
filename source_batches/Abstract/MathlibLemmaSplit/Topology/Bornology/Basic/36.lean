import Mathlib


variable {α β γ ι κ : Type*}

open Set Filter Bornology
lemma Bornology.isCobounded_image_iff [Bornology β] [Bornology α]
    {f : α → β} (h : cobounded β = (cobounded α).map f) {s : Set α} :
    IsCobounded (f '' s) ↔ IsCobounded s := by
  sorry
