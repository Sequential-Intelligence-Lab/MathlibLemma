import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Finset.preimage_subset_iff {α β} [DecidableEq α] [DecidableEq β]
    {f : α → β} {s : Finset β} {t : Finset α} :
    (t : Set α) ⊆ (s : Set β).preimage f ↔ ∀ a ∈ t, f a ∈ s := by
  have h_forward : (t : Set α) ⊆ (s : Set β).preimage f → ∀ a ∈ t, f a ∈ s := by
    intro h a ha
    have h₁ : (a : α) ∈ (t : Set α) := by exact ha
    have h₂ : (a : α) ∈ (s : Set β).preimage f := h h₁
    -- Simplify the condition to show f a ∈ s
    simp only [Set.mem_preimage, Set.mem_setOf_eq, Finset.mem_coe] at h₂ ⊢
    -- Use the fact that a is in the preimage to conclude f a ∈ s
    exact h₂
  
  have h_backward : (∀ a ∈ t, f a ∈ s) → (t : Set α) ⊆ (s : Set β).preimage f := by
    intro h
    -- Assume the hypothesis that for all a in t, f a is in s
    intro a ha
    -- Consider an arbitrary element a in the set t
    have h₁ : a ∈ t := by exact ha
    -- Since a is in t, we can use the hypothesis to get f a in s
    have h₂ : f a ∈ s := h a h₁
    -- Use the fact that f a is in s to show that a is in the preimage of s under f
    simp only [Set.mem_preimage, Set.mem_setOf_eq, Finset.mem_coe] at h₂ ⊢
    -- Simplify the goal to show a is in the preimage
    exact h₂
  
  have h_main : ((t : Set α) ⊆ (s : Set β).preimage f) ↔ ∀ a ∈ t, f a ∈ s := by
    constructor
    · -- Prove the forward direction: if (t : Set α) ⊆ (s : Set β).preimage f, then ∀ a ∈ t, f a ∈ s
      intro h
      exact h_forward h
    · -- Prove the backward direction: if ∀ a ∈ t, f a ∈ s, then (t : Set α) ⊆ (s : Set β).preimage f
      intro h
      exact h_backward h
  
  exact h_main
