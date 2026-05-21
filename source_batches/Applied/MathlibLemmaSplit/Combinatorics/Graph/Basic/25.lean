import Mathlib


variable {α β γ : Type*} {x y z u v w : α} {e f g : β}

open Set
lemma Graph.IsLink.not_isLink_of_not_edge_mem {G : Graph α β}
    (h : ¬ e ∈ E(G)) (hL : G.IsLink e x y) : False := by
  sorry
