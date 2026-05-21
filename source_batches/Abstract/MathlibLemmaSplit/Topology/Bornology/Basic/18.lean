import Mathlib


variable {α β γ ι κ : Type*}

open Set Filter Bornology
lemma Bornology.isBounded_preimage_snd [Bornology α] [Bornology β]
    {t : Set β} (ht : IsBounded t) :
    IsBounded ((Prod.snd) ⁻¹' t : Set (α × β)) := by
  sorry
