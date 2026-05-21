import Mathlib


variable {α β γ ι κ : Type*}

open Set Filter Bornology
lemma Bornology.isBounded_image_inl [Bornology α β]
    [Bornology (Sum α β)] {s : Set α} (hs : IsBounded s) :
    IsBounded (Sum.inl '' s : Set (Sum α β)) := by
  sorry
