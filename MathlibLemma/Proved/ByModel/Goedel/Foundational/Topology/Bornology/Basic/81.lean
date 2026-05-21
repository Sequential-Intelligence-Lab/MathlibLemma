import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Bornology.isBounded_inter_union [Bornology α]
    {s t u : Set α} (hs : IsBounded s) (ht : IsBounded t) (hu : IsBounded u) :
    IsBounded ((s ∩ t) ∪ u) := by
  have h_subset : s ∩ t ⊆ s := by
    intro x hx
    exact hx.1
  
  have h_inter : IsBounded (s ∩ t) := by
    apply hs.subset h_subset
  
  have h_union : IsBounded ((s ∩ t) ∪ u) := by
    apply IsBounded.union h_inter hu
  
  exact h_union