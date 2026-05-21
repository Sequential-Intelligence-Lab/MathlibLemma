import Mathlib


variable {α β γ ι κ : Type*}

open Set Filter Bornology

lemma Bornology.isBounded_inter_union [Bornology α]
    {s t u : Set α} (hs : IsBounded s) (ht : IsBounded t) (hu : IsBounded u) :
    IsBounded ((s ∩ t) ∪ u) := by
  -- `s ∩ t` is a subset of `s`, hence bounded
  have hst : IsBounded (s ∩ t) :=
    hs.subset (by
      intro x hx
      exact hx.1)
  -- union of bounded sets is bounded
  simpa using hst.union hu
