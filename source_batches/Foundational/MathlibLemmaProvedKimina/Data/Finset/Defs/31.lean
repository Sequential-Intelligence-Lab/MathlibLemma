import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma Finset.eq_empty_of_subset_empty {α} {s : Finset α}
    (h : s ⊆ (∅ : Finset α)) : s = ∅ := by
  apply Finset.eq_empty_iff_forall_not_mem.mpr
  intro x hx
  have h3 : x ∈ (∅ : Finset α) := h hx
  simp at h3