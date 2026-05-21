import Mathlib


variable {α β γ : Type*} {x y z u v w : α} {e f g : β}

open Set
lemma Graph.loopSet_subset_of_subset_incidenceSet {G : Graph α β}
    {x : α} {S : Set β}
    (hS : S ⊆ G.incidenceSet x)
    (hLoop : ∀ e ∈ S, G.IsLoopAt e x) :
    S ⊆ G.loopSet x := by
  sorry
