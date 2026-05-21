import Mathlib


variable {α β γ : Type*} {x y z u v w : α} {e f g : β}

open Set
lemma Graph.eq_of_vertexSet_subset_edgeSet_subset {G H : Graph α β}
    (hV₁ : V(G) ⊆ V(H)) (hV₂ : V(H) ⊆ V(G))
    (hE₁ : E(G) ⊆ E(H)) (hE₂ : E(H) ⊆ E(G))
    (hIs : ∀ e x y, G.IsLink e x y ↔ H.IsLink e x y) :
    G = H := by
  sorry
