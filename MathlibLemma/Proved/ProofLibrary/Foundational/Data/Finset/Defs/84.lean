import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Finset.subset_iff_ssubset_or_eq' {α} {s t : Finset α} :
    s ⊆ t ↔ s ⊂ t ∨ s = t := by
  have h_main : s ⊆ t ↔ s ⊂ t ∨ s = t := by
    constructor
    · -- Prove the forward direction: s ⊆ t → s ⊂ t ∨ s = t
      intro h
      by_cases h₁ : s = t
      · -- Case: s = t
        exact Or.inr h₁
      · -- Case: s ≠ t
        have h₂ : s ⊂ t := by
          -- Since s ⊆ t and s ≠ t, we have s ⊂ t
          apply Finset.ssubset_iff_subset_ne.mpr
          exact ⟨h, h₁⟩
        exact Or.inl h₂
    · -- Prove the backward direction: s ⊂ t ∨ s = t → s ⊆ t
      intro h
      cases h with
      | inl h =>
        -- Case: s ⊂ t
        exact h.subset
      | inr h =>
        -- Case: s = t
        rw [h]
        <;> simp
  exact h_main
