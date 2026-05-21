import Mathlib


variable {α β γ ι κ : Type*}

open Set Filter Bornology
lemma Bornology.isBounded_range_of_injective [Bornology α]
    {f : β → α} (hf : Function.Injective f)
    (hs : IsBounded (Set.range f)) :
    IsBounded (univ : Set β) := by
  sorry
