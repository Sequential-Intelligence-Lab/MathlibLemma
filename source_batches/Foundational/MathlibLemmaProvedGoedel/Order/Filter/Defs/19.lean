import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Filter.sInf_le_iff {α} (S : Set (Filter α)) (f : Filter α) :
    sInf S ≤ f ↔ ∀ s ∈ f, s ∈ sInf S := by
  have h_main : (sInf S ≤ f) ↔ (∀ s ∈ f, s ∈ sInf S) := by
    rw [Filter.le_def]
    <;>
    simp [Filter.mem_iInf]
    <;>
    tauto
  
  exact h_main