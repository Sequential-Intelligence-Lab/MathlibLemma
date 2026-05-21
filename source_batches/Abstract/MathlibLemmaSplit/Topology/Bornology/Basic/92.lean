import Mathlib


variable {α β γ ι κ : Type*}

open Set Filter Bornology
lemma Bornology.isCobounded_sUnion_family [Bornology α]
    {S : ι → Set (Set α)} (hfin : ∀ i, (S i).Finite)
    (h : ∀ i s ∈ S i, IsCobounded s) :
    IsCobounded (⋃ i, ⋂₀ S i) := by
  sorry
