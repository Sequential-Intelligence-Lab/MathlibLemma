import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


variable {α β γ ι κ : Type*}

open Set Filter Bornology
lemma Bornology.isBounded_union_inter [Bornology α]
    {s t u : Set α} (hs : IsBounded s) (ht : IsBounded t) (hu : IsBounded u) :
    IsBounded (s ∪ (t ∩ u)) := by 
  have h1 : s ∪ (t ∩ u) ⊆ s ∪ t := by
    intro x hx
    rcases hx with (h | h)
    · -- Case where x ∈ s
      left
      exact h
    · -- Case where x ∈ t ∩ u
      right
      exact h.1
  have h2 : IsBounded (s ∪ t) := by
    apply IsBounded.union
    exact hs
    exact ht
  apply IsBounded.subset h2
  exact h1