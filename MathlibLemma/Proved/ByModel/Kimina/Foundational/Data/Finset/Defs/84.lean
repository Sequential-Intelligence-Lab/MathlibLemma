import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma Finset.subset_iff_ssubset_or_eq' {α} {s t : Finset α} :
    s ⊆ t ↔ s ⊂ t ∨ s = t := by
  apply Iff.intro
  · -- Assume s ⊆ t, prove s ⊂ t ∨ s = t
    intro h
    by_cases h_eq : s = t
    · -- s = t
      right
      exact h_eq
    · -- s ≠ t
      left
      have h1 : s ⊆ t := h
      have h2 : s ≠ t := by
        intro h_eq'
        exfalso
        apply h_eq
        all_goals try tauto
      have h3 : s ⊂ t := by
        apply Finset.ssubset_iff_subset_ne.mpr
        constructor
        · exact h1
        · exact h2
      exact h3
  · -- Assume s ⊂ t ∨ s = t, prove s ⊆ t
    rintro (h | h)
    · -- Case s ⊂ t
      have h1 : s ⊆ t := by
        have h2 : s ⊂ t := h
        have h3 : s ⊆ t ∧ s ≠ t := Finset.ssubset_iff_subset_ne.mp h2
        tauto
      exact h1
    · -- Case s = t
      have h1 : s ⊆ t := by
        rw [show s = t by exact h]
        all_goals try simp
      exact h1