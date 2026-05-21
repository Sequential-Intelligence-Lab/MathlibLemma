import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem Finset.ssubset_empty_iff {α} {s : Finset α} :
    s ⊂ (∅ : Finset α) ↔ False := by
  constructor
  · -- Assume s ⊂ ∅, prove False
    intro h
    have h1 : s ⊆ (∅ : Finset α) := h.1
    have h7 : ¬( (∅ : Finset α) ⊆ s ) := h.2
    have h6 : s = (∅ : Finset α) := by
      have h3 : ∀ x : α, x ∈ s → x ∈ (∅ : Finset α) := by
        intro x hx
        apply h1
        exact hx
      have h4 : ∀ x : α, x ∉ s := by
        intro x
        intro hx
        have h5 : x ∈ (∅ : Finset α) := h3 x hx
        simp at h5
      have h6 : s = ∅ := by
        ext x
        simp [h4]
      exact h6
    have h8 : (∅ : Finset α) ⊆ s := by
      rw [show s = (∅ : Finset α) by exact h6]
      all_goals simp
    exfalso
    exact h7 h8
  · -- Assume False, prove s ⊂ ∅
    intro h
    cases h