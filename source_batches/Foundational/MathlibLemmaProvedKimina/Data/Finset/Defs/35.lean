import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

theorem Finset.subset_iff_subset_coe {α} {s t : Finset α} :
    s ⊆ t ↔ (s : Set α) ⊆ (t : Set α) := by
  constructor
  · -- Assume s ⊆ t, prove (s : Set α) ⊆ (t : Set α)
    intro h
    intro x hx
    have h1 : x ∈ (s : Set α) := hx
    have h2 : x ∈ s := by 
      simpa using h1
    have h3 : x ∈ t := h h2
    simp [h3]
  · -- Assume (s : Set α) ⊆ (t : Set α), prove s ⊆ t
    intro h
    intro x hx
    have h1 : x ∈ (s : Set α) := by 
      simp [hx]
    have h2 : x ∈ (t : Set α) := h h1
    have h3 : x ∈ t := by
      simpa using h2
    exact h3