import Mathlib


variable {α β γ : Type*} {x y z u v w : α} {e f g : β}

open Set
lemma Graph.Adj.ne_of_not_loop {G : Graph α β}
    (h : G.Adj x y) (hn : x ≠ y) :
    ∃ e, G.IsNonloopAt e x ∧ G.IsNonloopAt e y := by
  sorry
