import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Filter.mem_sets_iff {α} (f : Filter α) (s : Set α) :
    s ∈ f.sets ↔ s ∈ f := by
  have h_main : s ∈ f.sets ↔ s ∈ f := by
    constructor <;> intro h <;>
    (try cases h <;> simp_all [Filter.mem_sets]) <;>
    (try simp_all [Filter.mem_sets]) <;>
    (try tauto)
    <;>
    (try
      {
        -- This case is not actually reachable because of the way Filter.mem_sets is defined.
        -- However, we include it to ensure that all cases are covered.
        simp_all [Filter.mem_sets]
        <;> tauto
      })
  
  exact h_main
