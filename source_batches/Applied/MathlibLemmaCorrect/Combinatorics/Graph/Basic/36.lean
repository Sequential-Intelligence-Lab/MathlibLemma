import Mathlib


variable {α β γ : Type*} {x y z u v w : α} {e f g : β}

open Set
-- Edge and vertex sets structure

lemma Graph.edgeSet_subset_univ {G : Graph α β} :
    E(G) ⊆ (Set.univ : Set β) := by
  sorry
