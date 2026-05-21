import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


variable {α β γ : Type*} {x y z u v w : α} {e f g : β}

open Set
lemma Graph.incidenceSet_eq_empty_iff {G : Graph α β} (x : α) :
    G.incidenceSet x = (∅ : Set β) ↔
      ∀ e, ¬ G.Inc e x := by
  have h1 : (G.incidenceSet x : Set β) = { e : β | G.Inc e x } := by
    ext e
    simp [Graph.mem_incidenceSet]
  rw [h1]
  simp [Set.eq_empty_iff_forall_not_mem]