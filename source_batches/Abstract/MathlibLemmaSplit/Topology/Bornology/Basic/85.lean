import Mathlib


variable {α β γ ι κ : Type*}

open Set Filter Bornology
lemma Bornology.isBounded_image_equiv [Bornology α β]
    (e : α ≃ β)
    (h : cobounded β = (cobounded α).map e) {s : Set α} :
    IsBounded (e '' s) ↔ IsBounded s := by
  sorry
