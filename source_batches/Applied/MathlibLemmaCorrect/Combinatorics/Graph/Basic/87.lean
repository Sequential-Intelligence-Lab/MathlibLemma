import Mathlib


variable {α β γ : Type*} {x y z u v w : α} {e f g : β}

open Set
lemma Graph.card_edgeSet_pos_iff {G : Graph α β} :
    0 < Fintype.card (↥(E(G))) ↔ (E(G)).Nonempty := by
  sorry
