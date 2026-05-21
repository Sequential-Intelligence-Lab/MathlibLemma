import Mathlib


variable {α β γ : Type*} {x y z u v w : α} {e f g : β}

open Set
lemma Graph.ext_edgeSet_IsLink {G₁ G₂ : Graph α β}
    (hE : E(G₁) = E(G₂))
    (hIs : ∀ e x y, G₁.IsLink e x y ↔ G₂.IsLink e x y) :
    V(G₁) = V(G₂) := by
  sorry
