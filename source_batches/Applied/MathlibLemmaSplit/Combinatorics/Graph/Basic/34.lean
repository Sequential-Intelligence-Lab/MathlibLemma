import Mathlib


variable {α β γ : Type*} {x y z u v w : α} {e f g : β}

open Set
lemma Graph.IsLink.ends_eq_of_sym2_eq {G : Graph α β}
    (h : G.IsLink e x y) (h' : G.IsLink e z w)
    (hs : s(x, y) = s(z, w)) :
    (x = z ∧ y = w) ∨ (x = w ∧ y = z) := by
  sorry
