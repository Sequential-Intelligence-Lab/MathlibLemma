import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Finset.ssubset_of_subset_of_card_ne {α} [DecidableEq α] {s t : Finset α}
    (h₁ : s ⊆ t) (h₂ : s.card ≠ t.card) : s ⊂ t := by
  have h_main : ¬t ⊆ s := by
    intro h
    have h₃ : s = t := by
      apply Finset.Subset.antisymm h₁ h
    have h₄ : s.card = t.card := by
      rw [h₃]
    contradiction
  
  have h_final : s ⊂ t := by
    refine' Finset.ssubset_iff_subset_ne.mpr ⟨h₁, _⟩
    intro h
    have h₃ : t ⊆ s := by
      rw [h]
      <;> simp [Finset.subset_iff]
    exact h_main h₃
  
  exact h_final