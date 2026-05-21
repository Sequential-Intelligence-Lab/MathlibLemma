import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Finset.subset_iff_ssubset_or_eq {α} {s t : Finset α} :
    s ⊆ t ↔ s ⊂ t ∨ s = t := by
  have h_forward : s ⊆ t → s ⊂ t ∨ s = t := by
    intro h_subset
    by_cases h_eq : s = t
    · -- Case: s = t
      exact Or.inr h_eq
    · -- Case: s ≠ t
      have h_ssubset : s ⊂ t := by
        -- Since s ⊆ t and s ≠ t, we have s ⊂ t
        exact Finset.ssubset_iff_subset_ne.mpr ⟨h_subset, h_eq⟩
      exact Or.inl h_ssubset
  
  have h_backward : (s ⊂ t ∨ s = t) → s ⊆ t := by
    intro h
    cases h with
    | inl h_ssubset =>
      -- Case: s ⊂ t
      -- Since s ⊂ t, we have s ⊆ t by definition of strict subset
      exact h_ssubset.1
    | inr h_eq =>
      -- Case: s = t
      -- Since s = t, we have s ⊆ t by substitution
      rw [h_eq]
      <;> exact Finset.Subset.refl t
  
  have h_main : s ⊆ t ↔ s ⊂ t ∨ s = t := by
    constructor
    · -- Prove the forward direction: s ⊆ t → s ⊂ t ∨ s = t
      intro h
      exact h_forward h
    · -- Prove the backward direction: s ⊂ t ∨ s = t → s ⊆ t
      intro h
      exact h_backward h
  
  exact h_main