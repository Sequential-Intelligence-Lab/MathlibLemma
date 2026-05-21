import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma Finset.subset_iff_coe_subset {α} {s t : Finset α} :
    s ⊆ t ↔ (s : Set α) ⊆ (t : Set α) := by
  apply Iff.intro
  · -- Assume s ⊆ t, prove (s : Set α) ⊆ (t : Set α)
    intro h
    intro x hx
    have h1 : x ∈ s := by
      simpa using hx
    have h2 : x ∈ t := h h1
    simp [h2]
  · -- Assume (s : Set α) ⊆ (t : Set α), prove s ⊆ t
    intro h
    intro x hx
    have h1 : x ∈ (s : Set α) := by
      simp [hx]
    have h2 : x ∈ (t : Set α) := h h1
    simp at h2 ⊢
    all_goals tauto
