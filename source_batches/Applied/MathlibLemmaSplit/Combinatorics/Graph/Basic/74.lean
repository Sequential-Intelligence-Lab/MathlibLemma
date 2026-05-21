import Mathlib


variable {α β γ : Type*} {x y z u v w : α} {e f g : β}

open Set
lemma Graph.ext_loopSets {G₁ G₂ : Graph α β}
    (hV : V(G₁) = V(G₂))
    (hLoop : ∀ x e, G₁.IsLoopAt e x ↔ G₂.IsLoopAt e x) :
    G₁ = G₂ := by
  sorry
