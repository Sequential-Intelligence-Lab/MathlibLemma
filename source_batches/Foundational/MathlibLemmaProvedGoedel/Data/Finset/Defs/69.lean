import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Finset.subset_iff_forall_mem {α} {s t : Finset α} :
    s ⊆ t ↔ ∀ {a}, a ∈ s → a ∈ t := by
  have h_main : s ⊆ t ↔ ∀ (a : α), a ∈ s → a ∈ t := by
    apply Finset.subset_iff
    <;> simp_all
  
  have h_final : s ⊆ t ↔ ∀ {a}, a ∈ s → a ∈ t := by
    constructor <;> intro h
    · -- Prove the forward direction: if s ⊆ t, then ∀ {a}, a ∈ s → a ∈ t
      intro a ha
      have h₁ : ∀ (a : α), a ∈ s → a ∈ t := by
        intro a ha
        exact h ha
      exact h₁ a ha
    · -- Prove the backward direction: if ∀ {a}, a ∈ s → a ∈ t, then s ⊆ t
      have h₁ : ∀ (a : α), a ∈ s → a ∈ t := by
        intro a ha
        exact h ha
      exact h_main.mpr h₁
  
  exact h_final