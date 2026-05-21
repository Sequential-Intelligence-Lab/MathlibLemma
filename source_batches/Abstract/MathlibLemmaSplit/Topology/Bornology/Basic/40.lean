import Mathlib


variable {α β γ ι κ : Type*}

open Set Filter Bornology
lemma Bornology.isBounded_closure [TopologicalSpace α] [Bornology α]
    {s : Set α} (hs : IsBounded s) :
    IsBounded (closure s) := by
  sorry
