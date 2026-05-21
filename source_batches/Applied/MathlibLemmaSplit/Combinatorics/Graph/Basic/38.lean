import Mathlib


variable {α β γ : Type*} {x y z u v w : α} {e f g : β}

open Set
lemma Graph.edgeSet_nonempty_of_exists_isLink {G : Graph α β}
    (h : ∃ e x y, G.IsLink e x y) : (E(G)).Nonempty := by
  sorry
