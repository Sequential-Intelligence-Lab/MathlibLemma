import Mathlib


variable {α β γ : Type*} {x y z u v w : α} {e f g : β}

open Set
-- Loop sets lemmas

lemma Graph.loopSet_subset_edgeSet {G : Graph α β} (x : α) :
    G.loopSet x ⊆ E(G) := by
  sorry
