import Mathlib


variable {α β γ : Type*} {x y z u v w : α} {e f g : β}

open Set
lemma Graph.ext_incidenceSets {G₁ G₂ : Graph α β}
    (hV : V(G₁) = V(G₂))
    (hInc : ∀ x e, G₁.Inc e x ↔ G₂.Inc e x) :
    G₁ = G₂ := by
  sorry
