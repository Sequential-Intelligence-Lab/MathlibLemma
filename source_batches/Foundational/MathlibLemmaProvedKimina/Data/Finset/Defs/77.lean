import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma Finset.empty_ssubset_iff {α} {s : Finset α} :
    (∅ : Finset α) ⊂ s ↔ s ≠ ∅ := by
  constructor
  · -- Assume ∅ ⊂ s, prove s ≠ ∅
    intro h
    intro h2
    have h1 : (∅ : Finset α) ⊆ s := h.1
    have h2' : s ⊆ (∅ : Finset α) := by
      rw [show s = ∅ by exact_mod_cast h2]
      all_goals simp
    have h3 : ¬(s ⊆ (∅ : Finset α)) := h.2
    exfalso
    exact h3 h2'
  · -- Assume s ≠ ∅, prove ∅ ⊂ s
    intro h
    constructor
    · -- Show that ∅ ⊆ s
      intro x hx
      simp at hx ⊢
    · -- Show that s ⊆ ∅ is false
      intro h2
      have h4 : s ⊆ (∅ : Finset α) := h2
      have h6 : ∀ x : α, x ∈ s → x ∈ (∅ : Finset α) := by
        intro x hx
        apply h4
        exact hx
      have h7 : ∀ x : α, x ∉ s := by
        intro x
        intro hx
        have h9 : x ∈ s := hx
        have h10 : x ∈ (∅ : Finset α) := h6 x h9
        simp at h10
      have h5 : s = (∅ : Finset α) := by
        ext x
        simp at *
        all_goals try { tauto }
      exfalso
      exact h (by exact_mod_cast h5)