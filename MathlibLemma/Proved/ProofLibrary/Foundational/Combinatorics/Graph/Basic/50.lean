import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


variable {α β γ : Type*} {x y z u v w : α} {e f g : β}

open Set
lemma Graph.incidenceSet_eq_univ_iff {G : Graph α β} (x : α) :
    G.incidenceSet x = (Set.univ : Set β) ↔
      ∀ e, G.Inc e x := by 
  constructor
  · -- Forward direction: if incidenceSet x = univ, then all edges are incident to x
    intro h
    intro e
    have h1 : e ∈ G.incidenceSet x := by
      rw [h]
      simp
    simpa using h1
  · -- Backward direction: if all edges are incident to x, then incidenceSet x = univ
    intro h
    ext e
    simp
    have h2 : G.Inc e x := h e
    simpa using h2
