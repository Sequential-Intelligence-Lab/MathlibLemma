import Mathlib


variable {α β γ : Type*} {x y z u v w : α} {e f g : β}

open Set
lemma Graph.IsLink.of_inc_inc_unique {G : Graph α β}
    (hx : G.Inc e x) (hy : G.Inc e y)
    (huniq : ∀ z, G.Inc e z → z = x ∨ z = y) :
    G.IsLink e x y := by
  sorry
