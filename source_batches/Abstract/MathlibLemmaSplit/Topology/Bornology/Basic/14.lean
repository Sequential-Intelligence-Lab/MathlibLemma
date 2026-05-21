import Mathlib


variable {α β γ ι κ : Type*}

open Set Filter Bornology
lemma Bornology.isBounded_fst_image [Bornology α] [Bornology β]
    {s : Set (α × β)} (hs : IsBounded s) :
    IsBounded ((Prod.fst) '' s : Set α) := by
  sorry
