import Mathlib


variable {α β γ : Type*} {x y z u v w : α} {e f g : β}

open Set
-- Images and preimages under functions on vertices/edges

lemma Graph.IsLink.comp_vertexMap {G : Graph α β}
    (f : α → γ) {e : β} {x y : α}
    (h : G.IsLink e x y) :
    ∃ x' y', x' = f x ∧ y' = f y := by
  sorry
