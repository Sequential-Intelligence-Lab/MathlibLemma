import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma Finset.subset_empty_iff {α} {s : Finset α} :
    s ⊆ (∅ : Finset α) ↔ s = ∅ := by
  constructor
  · -- Assume s ⊆ ∅, prove s = ∅
    intro h
    have h1 : s = ∅ := by
      ext x
      have hx : x ∈ s → x ∈ (∅ : Finset α) := by
        apply h
      have hx2 : x ∉ s := by
        intro h3
        have h4 : x ∈ (∅ : Finset α) := hx h3
        simp at h4
      have hx3 : x ∈ s ↔ x ∈ (∅ : Finset α) := by
        constructor
        · -- Assume x ∈ s, prove x ∈ ∅
          intro h3
          exfalso
          have h4 : x ∉ s := hx2
          have h5 : x ∈ s := h3
          contradiction
        · -- Assume x ∈ ∅, prove x ∈ s
          intro h3
          simp at h3
          all_goals try exfalso
          all_goals try tauto
      tauto
    exact h1
  · -- Assume s = ∅, prove s ⊆ ∅
    intro h
    rw [h]
    all_goals try simp