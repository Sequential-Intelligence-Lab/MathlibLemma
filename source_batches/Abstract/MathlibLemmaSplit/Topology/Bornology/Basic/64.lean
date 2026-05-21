import Mathlib


variable {α β γ ι κ : Type*}

open Set Filter Bornology
lemma Bornology.isBounded_preimage_graph_projection [Bornology α] [Bornology β]
    {f : α → β} :
    IsBounded {x : α | True} → IsBounded {p : α × β | p.2 = f p.1} := by
  sorry
