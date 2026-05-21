import Mathlib


variable {α β γ ι κ : Type*}

open Set Filter Bornology
lemma Bornology.isBounded_snd_image [Bornology α] [Bornology β]
    {s : Set (α × β)} (hs : IsBounded s) :
    IsBounded ((Prod.snd) '' s : Set β) := by
  sorry
