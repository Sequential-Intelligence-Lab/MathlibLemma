import Mathlib


variable {α β γ : Type*} {x y z u v w : α} {e f g : β}

open Set
lemma Graph.Inc.not_inc_of_not_edge_mem {G : Graph α β}
    (h : ¬ e ∈ E(G)) (hx : G.Inc e x) : False := by
  sorry
