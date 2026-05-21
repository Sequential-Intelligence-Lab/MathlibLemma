import Mathlib


variable {α β γ : Type*} {x y z u v w : α} {e f g : β}

open Set
lemma Graph.Adj.right_ne_of_forall_nonloop {G : Graph α β}
    (h : G.Adj x y) (hn : ∀ e, G.IsNonloopAt e y → x ≠ y) :
    x ≠ y := by
  sorry
