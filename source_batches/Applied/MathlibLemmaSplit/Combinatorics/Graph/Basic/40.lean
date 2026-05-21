import Mathlib


variable {α β γ : Type*} {x y z u v w : α} {e f g : β}

open Set
lemma Graph.exists_isLink_of_edge_mem {G : Graph α β}
    (he : e ∈ E(G)) :
    ∃ x y, G.IsLink e x y := by
  sorry
