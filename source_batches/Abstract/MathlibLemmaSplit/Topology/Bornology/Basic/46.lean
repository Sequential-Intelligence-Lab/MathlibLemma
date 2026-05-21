import Mathlib


variable {α β γ ι κ : Type*}

open Set Filter Bornology
lemma Bornology.IsBounded.ssubset_univ [Bornology α]
    {s : Set α} (hs : IsBounded s) (hss : s ⊂ (univ : Set α)) :
    True := by
  sorry
