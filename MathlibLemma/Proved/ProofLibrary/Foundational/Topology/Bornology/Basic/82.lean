import Mathlib


variable {α β γ ι κ : Type*}

open Set Filter Bornology

lemma Bornology.isBounded_union_inter [Bornology α]
    {s t u : Set α} (hs : IsBounded s) (ht : IsBounded t) (hu : IsBounded u) :
    IsBounded (s ∪ (t ∩ u)) := by
  -- `t ∩ u` is a subset of `t`
  have hsubset : t ∩ u ⊆ t := by
    intro x hx
    exact hx.1
  -- hence it is bounded since `t` is bounded
  have htu : IsBounded (t ∩ u) := ht.subset hsubset
  -- union of two bounded sets is bounded
  exact hs.union htu
