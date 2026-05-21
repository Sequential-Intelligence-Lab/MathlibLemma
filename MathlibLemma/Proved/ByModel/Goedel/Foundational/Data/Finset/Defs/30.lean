import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Finset.empty_subset_iff {α} {s : Finset α} :
    (∅ : Finset α) ⊆ s := by
  have h_main : (∅ : Finset α) ⊆ s := by
    intro x hx
    -- Since x is in the empty set, this case is impossible, so we can derive a contradiction.
    exfalso
    exact Finset.not_mem_empty x hx
  exact h_main