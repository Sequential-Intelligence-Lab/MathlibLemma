import Mathlib


variable {α β γ : Type*} {x y z u v w : α} {e f g : β}

open Set
lemma Graph.card_vertexSet_pos_iff {G : Graph α β} :
    0 < Fintype.card (↥(V(G))) ↔ (V(G)).Nonempty := by
  sorry
