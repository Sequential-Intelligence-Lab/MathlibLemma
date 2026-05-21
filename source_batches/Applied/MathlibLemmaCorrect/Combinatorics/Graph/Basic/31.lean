import Mathlib


variable {α β γ : Type*} {x y z u v w : α} {e f g : β}

open Set
lemma Graph.IsLink.ne_of_not_vertex_mem_right {G : Graph α β}
    (hy : y ∉ V(G)) (h : G.IsLink e x y) : False := by
  sorry
