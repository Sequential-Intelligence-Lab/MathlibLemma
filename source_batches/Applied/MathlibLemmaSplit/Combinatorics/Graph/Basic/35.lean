import Mathlib


variable {α β γ : Type*} {x y z u v w : α} {e f g : β}

open Set
lemma Graph.eq_of_same_sym2_ends {G : Graph α β}
    {e f : β} {x y : α}
    (he : G.IsLink e x y) (hf : G.IsLink f x y)
    (h_sym : s(x, y) = s(x, y)) :
    e = f := by
  sorry
