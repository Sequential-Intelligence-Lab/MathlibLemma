import Mathlib


variable {α β γ : Type*} {x y z u v w : α} {e f g : β}

open Set
lemma Graph.not_adj_of_disjoint_vertexSets {G : Graph α β}
    {x y : α}
    (hx : x ∉ V(G)) (hy : y ∉ V(G)) :
    ¬ G.Adj x y := by
  sorry
