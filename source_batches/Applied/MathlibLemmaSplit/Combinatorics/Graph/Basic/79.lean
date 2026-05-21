import Mathlib


variable {α β γ : Type*} {x y z u v w : α} {e f g : β}

open Set
lemma Graph.Adj.comp_vertexMap {G : Graph α β}
    (f : α → γ) {x y : α}
    (h : G.Adj x y) :
    ∃ x' y', x' = f x ∧ y' = f y := by
  sorry

-- Finite-type interactions (cardinalities, for finite types)

variable [Fintype β] [DecidableEq β] [DecidableEq α]
