import Mathlib


variable {α β γ ι κ : Type*}

open Set Filter Bornology
lemma Bornology.isBounded_sInter_Union [Bornology α]
    {S : Set (Set α)} (hS : S.Finite) :
    IsBounded (⋃ s ∈ S, s) := by
  sorry
