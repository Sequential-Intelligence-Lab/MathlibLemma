import Mathlib


variable {α β γ : Type*} {x y z u v w : α} {e f g : β}

open Set
lemma Graph.vertexSet_subset_univ {G : Graph α β} :
    V(G) ⊆ (Set.univ : Set α) := by
  sorry
