import Mathlib


variable {α β γ : Type*} {x y z u v w : α} {e f g : β}

open Set
lemma Graph.Adj.not_adj_of_not_vertex_mem_left {G : Graph α β}
    (hx : x ∉ V(G)) : ¬ G.Adj x y := by
  sorry
