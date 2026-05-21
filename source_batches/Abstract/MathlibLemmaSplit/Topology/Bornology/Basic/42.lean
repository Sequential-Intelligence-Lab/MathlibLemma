import Mathlib


variable {α β γ ι κ : Type*}

open Set Filter Bornology
lemma Bornology.isBounded_frontier [TopologicalSpace α] [Bornology α]
    {s : Set α} (hs : IsBounded s) :
    IsBounded (frontier s) := by
  sorry
