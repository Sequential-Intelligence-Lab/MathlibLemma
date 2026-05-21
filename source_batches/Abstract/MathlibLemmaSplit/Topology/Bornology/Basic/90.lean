import Mathlib


variable {α β γ ι κ : Type*}

open Set Filter Bornology
lemma Bornology.isCobounded_of_image_preimage [Bornology α β]
    {f : α → β} {s : Set β}
    (hs : IsCobounded (f ⁻¹' s)) (hmono : Monotone f) :
    IsCobounded s := by
  sorry
