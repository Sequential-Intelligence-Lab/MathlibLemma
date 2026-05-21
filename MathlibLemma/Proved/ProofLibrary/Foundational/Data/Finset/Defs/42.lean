import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem Finset.ssubset_iff_subset_and_ne {α} {s t : Finset α} :
    s ⊂ t ↔ s ⊆ t ∧ t ≠ s := by
  constructor
  · -- Forward direction: s ⊂ t → s ⊆ t ∧ t ≠ s
    intro h
    have h1 : s ⊆ t := h.1
    have h2 : ¬t ⊆ s := h.2
    have h3 : t ≠ s := by
      intro h_eq
      have h4 : t ⊆ s := by 
        rw [show t = s by exact h_eq]
        all_goals simp
      exfalso
      exact h2 h4
    exact ⟨h1, h3⟩
  · -- Backward direction: s ⊆ t ∧ t ≠ s → s ⊂ t
    rintro ⟨h1, h2⟩
    have h3 : ¬t ⊆ s := by
      intro h4
      have h5 : s = t := by 
        apply Finset.Subset.antisymm
        exact h1
        exact h4
      have h6 : t = s := by 
        have h7 : s = t := h5
        tauto
      exfalso
      exact h2 h6
    exact ⟨h1, h3⟩
