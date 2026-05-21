import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Finset.ssubset_ne {α} {s t : Finset α} (h : s ⊂ t) : s ≠ t := by
  have h_main : s ≠ t := by
    intro h_eq
    have h_subset : t ⊆ s := by
      rw [h_eq]
      <;> exact Finset.Subset.refl t
    have h_not_subset : ¬t ⊆ s := h.2
    exact h_not_subset h_subset
  exact h_main