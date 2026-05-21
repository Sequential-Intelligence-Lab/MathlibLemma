import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma Finset.forall_subset_iff {α} {s t : Finset α} :
    (∀ a ∈ s, a ∈ t) ↔ s ⊆ t := by
  apply Iff.intro
  · -- Assume h : ∀ a ∈ s, a ∈ t, prove s ⊆ t
    intro h
    intro x hx
    have hx2 : x ∈ s := hx
    specialize h x hx2
    simpa using h
  · -- Assume h : s ⊆ t, prove ∀ a ∈ s, a ∈ t
    intro h
    intro a ha
    have ha2 : a ∈ s := ha
    have ht : a ∈ t := by
      apply h
      exact ha2
    exact ht