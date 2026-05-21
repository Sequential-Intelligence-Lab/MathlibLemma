import Mathlib


variable {α β γ ι κ : Type*}

open Set Filter Bornology
lemma Bornology.isCobounded_sUnion_Union [Bornology α]
    {S : Set (Set α)} (hS : S.Finite) :
    IsCobounded (⋂ s ∈ S, s) := by
  sorry
