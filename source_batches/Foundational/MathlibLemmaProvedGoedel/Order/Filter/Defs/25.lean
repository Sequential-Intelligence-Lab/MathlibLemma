import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Filter.mem_principal_iff_subset {α} {s t : Set α} :
    s ∈ (Filter.principal t : Filter α) ↔ t ⊆ s := by
  have h_main : s ∈ (Filter.principal t : Filter α) ↔ t ⊆ s := by
    rw [Filter.mem_principal]
    <;> simp [Set.subset_def]
    <;> tauto
  
  exact h_main