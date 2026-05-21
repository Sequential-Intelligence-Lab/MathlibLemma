import Mathlib


variable {α β γ ι κ : Type*}

open Set Filter Bornology
lemma Bornology.isBounded_sInter_family [Bornology α]
    {S : ι → Set (Set α)} (hfin : ∀ i, (S i).Finite)
    (h : ∀ i s ∈ S i, IsBounded s) :
    IsBounded (⋂ i, ⋃₀ S i) := by
  sorry
