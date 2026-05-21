import Mathlib


variable {α β γ : Type*} {x y z u v w : α} {e f g : β}

open Set
-- Extensionality-style lemmas

lemma Graph.ext_vertexSet_edgeSet_IsLink {G₁ G₂ : Graph α β}
    (hV : V(G₁) = V(G₂))
    (hE : E(G₁) = E(G₂))
    (hIs : ∀ e x y, G₁.IsLink e x y ↔ G₂.IsLink e x y) :
    G₁ = G₂ := by
  sorry
