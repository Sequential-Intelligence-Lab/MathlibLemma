import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

variable {α β γ ι κ : Type*}

open Set Filter Bornology
lemma Bornology.isBounded_inter_isCobounded [Bornology α]
    {s t : Set α} (hs : IsBounded s) (ht : IsCobounded t) :
    IsBounded (s ∩ t) := by 
  exact hs.subset inter_subset_left