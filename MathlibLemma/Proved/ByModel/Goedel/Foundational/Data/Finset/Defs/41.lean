import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Finset.ssubset_iff_ne_and_subset {α} {s t : Finset α} :
    s ⊂ t ↔ s ≠ t ∧ s ⊆ t := by
  have h_forward : s ⊂ t → s ≠ t ∧ s ⊆ t := by
    intro h
    have h₁ : s ⊆ t := h.1
    have h₂ : ¬t ⊆ s := h.2
    have h₃ : s ≠ t := by
      by_contra h₄
      have h₅ : s = t := h₄
      have h₆ : t ⊆ s := by
        rw [h₅]
        <;> exact Finset.Subset.refl s
      exact h₂ h₆
    exact ⟨h₃, h₁⟩
  
  have h_backward : (s ≠ t ∧ s ⊆ t) → s ⊂ t := by
    intro h
    have h₁ : s ⊆ t := h.2
    have h₂ : s ≠ t := h.1
    have h₃ : ¬t ⊆ s := by
      by_contra h₄
      have h₅ : t ⊆ s := h₄
      have h₆ : s = t := by
        apply Finset.Subset.antisymm h₁ h₅
      exact h₂ h₆
    exact ⟨h₁, h₃⟩
  
  have h_main : s ⊂ t ↔ s ≠ t ∧ s ⊆ t := by
    constructor
    · -- Prove the forward direction: s ⊂ t → s ≠ t ∧ s ⊆ t
      intro h
      exact h_forward h
    · -- Prove the backward direction: s ≠ t ∧ s ⊆ t → s ⊂ t
      intro h
      exact h_backward h
  
  exact h_main