import Mathlib


variable {α β γ : Type*} {x y z u v w : α} {e f g : β}

open Set
lemma Graph.subset_vertexSet_of_forall_inc {G : Graph α β}
    {S : Set α} (hS : ∀ x ∈ S, ∃ e, G.Inc e x) :
    S ⊆ V(G) := by
  sorry
