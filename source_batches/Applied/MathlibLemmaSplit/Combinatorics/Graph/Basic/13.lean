import Mathlib


variable {α β γ : Type*} {x y z u v w : α} {e f g : β}

open Set
lemma Graph.IsLink.ne_right_of_left_ne {G : Graph α β}
    (h : G.IsLink e x y) (h' : G.IsLink e x z) (hyz : y ≠ z) :
    False := by
  sorry
