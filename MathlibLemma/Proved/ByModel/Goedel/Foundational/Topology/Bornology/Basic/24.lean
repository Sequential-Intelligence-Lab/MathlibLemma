import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Bornology.isBounded_inter_isCobounded [Bornology α]
    {s t : Set α} (hs : IsBounded s) (ht : IsCobounded t) :
    IsBounded (s ∩ t) := by
  have h_subset : s ∩ t ⊆ s := by
    intro x hx
    exact hx.1
  
  have h_main : IsBounded (s ∩ t) := by
    -- Use the fact that s ∩ t ⊆ s and s is bounded to conclude that s ∩ t is bounded
    have h₁ : s ∩ t ⊆ s := h_subset
    -- Use the property of bornology that subsets of bounded sets are bounded
    have h₂ : IsBounded (s ∩ t) := by
      -- Apply the subsets axiom to show that s ∩ t is bounded
      exact hs.subset h₁
    exact h₂
  
  exact h_main