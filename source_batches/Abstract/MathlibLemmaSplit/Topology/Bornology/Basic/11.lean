import Mathlib


variable {α β γ ι κ : Type*}

open Set Filter Bornology
lemma Bornology.isBounded_preimage_inl [Bornology α β]
    [Bornology (Sum α β)] {s : Set (Sum α β)}
    (hs : IsBounded s) :
    IsBounded (Sum.inl ⁻¹' s : Set α) := by
  sorry
