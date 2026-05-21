import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem Finset.subset_iff_ssubset_or_eq {α} {s t : Finset α} :
    s ⊆ t ↔ s ⊂ t ∨ s = t := by
  constructor
  · -- Forward direction: s ⊆ t implies s ⊂ t or s = t
    intro h
    by_cases h2 : s = t
    · -- s = t
      right
      exact h2
    · -- s ≠ t
      left
      have h3 : s ⊆ t := h
      have h4 : ¬(t ⊆ s) := by
        intro h5
        have h6 : s = t := by 
          apply Finset.Subset.antisymm
          · exact h
          · exact h5
        tauto
      exact ⟨h3, h4⟩
  · -- Backward direction: s ⊂ t or s = t implies s ⊆ t
    rintro (h | h)
    · -- Case s ⊂ t
      exact h.1
    · -- Case s = t
      rw [h]
      all_goals simp