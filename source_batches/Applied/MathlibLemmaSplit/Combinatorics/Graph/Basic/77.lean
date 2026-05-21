import Mathlib


variable {α β γ : Type*} {x y z u v w : α} {e f g : β}

open Set
lemma Graph.Inc.comp_vertexMap {G : Graph α β}
    (f : α → γ) {e : β} {x : α}
    (h : G.Inc e x) :
    ∃ y, y = f x := by
  sorry
