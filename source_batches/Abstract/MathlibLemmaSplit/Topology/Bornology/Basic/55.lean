import Mathlib


variable {α β γ ι κ : Type*}

open Set Filter Bornology
lemma Bornology.isBounded_image_finite [Bornology α]
    {f : β → α} {s : Set β} (hfin : (f '' s).Finite) :
    IsBounded (f '' s) := by
  sorry
