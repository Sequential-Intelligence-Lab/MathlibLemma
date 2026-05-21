import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Finset.eq_empty_of_subset_empty {α} {s : Finset α}
    (h : s ⊆ (∅ : Finset α)) : s = ∅ := by
  apply Finset.ext
  intro x
  constructor
  . intro hx
    exact h hx
  . intro hx_empty
    exact absurd hx_empty (Finset.not_mem_empty x)