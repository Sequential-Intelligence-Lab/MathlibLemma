import Mathlib


variable {α β γ : Type*} {x y z u v w : α} {e f g : β}

open Set
lemma Graph.Adj.not_adj_of_not_vertex_mem_right {G : Graph α β}
    (hy : y ∉ V(G)) : ¬ G.Adj x y := by
  sorry
