import Mathlib


variable {α β γ ι κ : Type*}

open Set Filter Bornology
lemma Bornology.isBounded_comp_right [Bornology α β γ]
    [Bornology β] [Bornology γ] {f : α → β} {g : β → γ}
    (hf : (cobounded β).comap f ≤ cobounded α)
    (hg : (cobounded γ).comap g ≤ cobounded β)
    {s : Set α} (hs : IsBounded s) :
    IsBounded ((fun x => g (f x)) '' s) := by
  sorry
