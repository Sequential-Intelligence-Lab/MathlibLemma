import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma Finset.subset_coe_iff {α} {s t : Finset α} :
    (s : Set α) ⊆ (t : Set α) ↔ s ⊆ t := by
  constructor
  · -- Assume (s : Set α) ⊆ (t : Set α), prove s ⊆ t
    intro h
    intro x hx
    have h2 : x ∈ (s : Set α) := by
      exact Finset.mem_coe.mpr hx
    have h3 : x ∈ (t : Set α) := h h2
    have h4 : x ∈ t := by
      exact Finset.mem_coe.mp h3
    exact h4
  · -- Assume s ⊆ t, prove (s : Set α) ⊆ (t : Set α)
    intro h
    intro x hx
    have h2 : x ∈ s := by
      exact Finset.mem_coe.mp hx
    have h3 : x ∈ t := h h2
    have h4 : x ∈ (t : Set α) := by
      exact Finset.mem_coe.mpr h3
    exact h4