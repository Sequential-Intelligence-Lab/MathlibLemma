import Mathlib


variable {α β γ ι κ : Type*}

open Set Filter Bornology
lemma Bornology.isCobounded_union_isBounded [Bornology α]
    {s t : Set α} (hs : IsCobounded s) (ht : IsBounded t) :
    IsCobounded (s ∪ t) := by
  sorry
