import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Graph.mem_incidenceSet_iff {G : Graph α β} {x : α} {e : β} :
    e ∈ G.incidenceSet x ↔ G.Inc e x := by
  have h_main : e ∈ G.incidenceSet x ↔ G.Inc e x := by
    simp only [Graph.mem_incidenceSet]
    <;> aesop
  
  exact h_main
