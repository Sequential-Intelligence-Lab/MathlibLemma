import Mathlib


variable {α β γ : Type*} {x y z u v w : α} {e f g : β}

open Set
lemma Graph.card_loopSet_le_edgeSet {G : Graph α β} (x : α) :
    Fintype.card (↥(G.loopSet x)) ≤ Fintype.card (↥(E(G))) := by
  sorry
