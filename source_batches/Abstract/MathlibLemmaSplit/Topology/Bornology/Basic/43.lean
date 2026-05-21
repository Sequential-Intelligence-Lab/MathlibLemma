import Mathlib


variable {α β γ ι κ : Type*}

open Set Filter Bornology
lemma Bornology.isBounded_of_compact [TopologicalSpace α] [Bornology α]
    {s : Set α} (hs : IsCompact s) :
    IsBounded s := by
  sorry
