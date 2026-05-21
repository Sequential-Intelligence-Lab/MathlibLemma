import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Finset.empty_ssubset_iff {α} {s : Finset α} :
    (∅ : Finset α) ⊂ s ↔ s ≠ ∅ := by
  have h_subset_empty : s ⊆ (∅ : Finset α) ↔ s = ∅ := by
    apply Finset.subset_empty
    <;> simp_all
  
  have h_forward : (∅ : Finset α) ⊂ s → s ≠ ∅ := by
    intro h
    have h₁ : ¬s ⊆ (∅ : Finset α) := h.2
    intro h₂
    have h₃ : s ⊆ (∅ : Finset α) := by
      rw [h₂]
      <;> simp
    exact h₁ h₃
  
  have h_backward : s ≠ ∅ → (∅ : Finset α) ⊂ s := by
    intro h
    have h₁ : (∅ : Finset α) ⊆ s := Finset.empty_subset s
    have h₂ : ¬s ⊆ (∅ : Finset α) := by
      intro h₃
      have h₄ : s = ∅ := by
        have h₅ : s ⊆ (∅ : Finset α) := h₃
        have h₆ : s ⊆ (∅ : Finset α) ↔ s = ∅ := h_subset_empty
        exact (h₆.mp h₅)
      exact h h₄
    exact ⟨h₁, h₂⟩
  
  have h_main : (∅ : Finset α) ⊂ s ↔ s ≠ ∅ := by
    constructor
    · -- Prove the forward direction: if ∅ ⊂ s, then s ≠ ∅
      intro h
      exact h_forward h
    · -- Prove the backward direction: if s ≠ ∅, then ∅ ⊂ s
      intro h
      exact h_backward h
  
  exact h_main