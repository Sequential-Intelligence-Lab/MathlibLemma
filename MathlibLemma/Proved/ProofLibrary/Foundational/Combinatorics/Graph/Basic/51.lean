import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Graph.incidenceSet_mono_of_vertexSubset {G : Graph α β}
    {x y : α} (hxy : x = y) :
    G.incidenceSet x ⊆ G.incidenceSet y := by
  have h_main : G.incidenceSet x = G.incidenceSet y := by
    rw [Set.ext_iff]
    intro e
    simp only [Graph.mem_incidenceSet]
    <;> simp_all [hxy]
    <;> tauto
  
  have h_final : G.incidenceSet x ⊆ G.incidenceSet y := by
    rw [h_main]
    <;> exact Set.Subset.refl _
  
  exact h_final
