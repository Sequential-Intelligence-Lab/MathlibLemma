import Mathlib


variable {α β γ ι κ : Type*}

open Set Filter Bornology
lemma Bornology.isBounded_preimage_fst [Bornology α] [Bornology β]
    {t : Set α} (ht : IsBounded t) :
    IsBounded ((Prod.fst) ⁻¹' t : Set (α × β)) := by
  sorry
