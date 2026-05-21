import Mathlib


variable {α β γ : Type*} {x y z u v w : α} {e f g : β}

open Set
lemma Graph.Inc.other_mem_vertexSet {G : Graph α β}
    (h : G.Inc e x) : h.other ∈ V(G) := by
  sorry
