import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Finset.empty_subset_iff {α} {s : Finset α} :
    (∅ : Finset α) ⊆ s := by
  intro x hx
  exfalso
  exact Finset.not_mem_empty x hx