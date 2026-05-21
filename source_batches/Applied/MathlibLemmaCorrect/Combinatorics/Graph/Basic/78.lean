import Mathlib


variable {α β γ : Type*} {x y z u v w : α} {e f g : β}

open Set
lemma Graph.Inc.comp_edgeMap {G : Graph α β}
    (g : β → γ) {e : β} {x : α}
    (h : G.Inc e x) :
    ∃ e', e' = g e := by
  sorry
