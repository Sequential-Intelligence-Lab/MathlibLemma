import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Finset.subset_iff_subset_coe {α} {s t : Finset α} :
    s ⊆ t ↔ (s : Set α) ⊆ (t : Set α) := by
  constructor
  · -- Forward direction: s ⊆ t implies (s : Set α) ⊆ (t : Set α)
    intro h
    intro x hx
    -- Since x ∈ (s : Set α), we have x ∈ s as a Finset
    have h₁ : x ∈ s := by exact hx
    -- Using h : s ⊆ t, we get x ∈ t as a Finset
    have h₂ : x ∈ t := h h₁
    -- Since x ∈ t as a Finset, we have x ∈ (t : Set α)
    exact h₂
  · -- Backward direction: (s : Set α) ⊆ (t : Set α) implies s ⊆ t
    intro h
    intro x hx
    -- Since x ∈ s as a Finset, we have x ∈ (s : Set α)
    have h₁ : x ∈ (s : Set α) := by exact hx
    -- Using h : (s : Set α) ⊆ (t : Set α), we get x ∈ (t : Set α)
    have h₂ : x ∈ (t : Set α) := h h₁
    -- Since x ∈ (t : Set α), we have x ∈ t as a Finset
    exact h₂