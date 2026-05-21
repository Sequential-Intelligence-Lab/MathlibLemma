import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem Finset.subset_iff_forall_mem {α} {s t : Finset α} :
    s ⊆ t ↔ ∀ {a}, a ∈ s → a ∈ t := by 
  apply Iff.intro
  · -- Assume s ⊆ t, prove ∀ {a}, a ∈ s → a ∈ t
    intro h
    intro a ha
    have h1 : a ∈ t := h ha
    exact h1
  · -- Assume ∀ {a}, a ∈ s → a ∈ t, prove s ⊆ t
    intro h
    intro a ha
    have h2 : a ∈ t := by
      apply h
      all_goals try exact ha
    exact h2
