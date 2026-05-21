import Mathlib


variable {α β γ ι κ : Type*}

open Set Filter Bornology
lemma Bornology.isBounded_preimage_inr [Bornology α β]
    [Bornology (Sum α β)] {s : Set (Sum α β)}
    (hs : IsBounded s) :
    IsBounded (Sum.inr ⁻¹' s : Set β) := by
  sorry
