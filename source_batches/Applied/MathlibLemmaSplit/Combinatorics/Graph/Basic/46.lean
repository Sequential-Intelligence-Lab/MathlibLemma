import Mathlib


variable {α β γ : Type*} {x y z u v w : α} {e f g : β}

open Set
lemma Graph.incidenceSet_subset_of_subset {G : Graph α β}
    {x : α} {S : Set β} (hS : S ⊆ G.incidenceSet x) :
    S ⊆ E(G) := by
  sorry
