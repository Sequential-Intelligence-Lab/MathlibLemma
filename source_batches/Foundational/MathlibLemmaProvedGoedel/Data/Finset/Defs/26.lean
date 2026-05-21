import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Finset.ssubset_of_subset_of_not_subset {α} {s t u : Finset α}
    (h₁ : s ⊆ t) (h₂ : ¬ t ⊆ u) (h₃ : u ⊆ t) : u ⊂ t := by
  have h_subset : u ⊆ t := by
    exact h₃
  
  have h_ne : u ≠ t := by
    intro h
    have h₄ : t ⊆ u := by
      rw [h] at *
      <;> exact Finset.Subset.refl t
    exact h₂ h₄
  
  have h_main : u ⊂ t := by
    refine' Finset.ssubset_iff_subset_ne.mpr ⟨h_subset, h_ne⟩
  
  exact h_main