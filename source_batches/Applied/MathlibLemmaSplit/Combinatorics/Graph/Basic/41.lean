import Mathlib


variable {α β γ : Type*} {x y z u v w : α} {e f g : β}

open Set
lemma Graph.exists_inc_of_edge_mem {G : Graph α β}
    (he : e ∈ E(G)) : ∃ x, G.Inc e x := by
  sorry
