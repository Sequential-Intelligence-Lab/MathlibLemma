import Mathlib


variable {α β γ ι κ : Type*}

open Set Filter Bornology
lemma Bornology.isBounded_graph_of_function [Bornology α] [Bornology β]
    {f : α → β} (hf : ∀ s, IsBounded s → IsBounded (f '' s)) :
    IsBounded {p : α × β | p.2 = f p.1} := by
  sorry
