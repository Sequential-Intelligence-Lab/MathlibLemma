import Mathlib


variable {α β γ ι κ : Type*}

open Set Filter Bornology
lemma Bornology.isCobounded_symmDiff [Bornology α]
    {s t : Set α} (hs : IsCobounded s) (ht : IsCobounded t) :
    IsCobounded (s ∆ t) := by
  sorry
