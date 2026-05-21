import Mathlib


variable {α β γ ι κ : Type*}

open Set Filter Bornology
lemma Bornology.isBounded_of_image_preimage [Bornology α β]
    {f : α → β} {s : Set β}
    (hs : IsBounded (f ⁻¹' s)) (hmono : Monotone f) :
    IsBounded s := by
  sorry
