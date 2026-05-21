import Mathlib


variable {α β γ : Type*} {x y z u v w : α} {e f g : β}

open Set
lemma Graph.not_Inc_of_not_vertex_mem {G : Graph α β}
    (hx : x ∉ V(G)) : ¬ G.Inc e x := by
  sorry
