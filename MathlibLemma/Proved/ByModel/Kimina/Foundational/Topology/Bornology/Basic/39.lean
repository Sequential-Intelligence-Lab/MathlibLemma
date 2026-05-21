import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


variable {α β γ ι κ : Type*}

open Set Filter Bornology
lemma Bornology.isBounded_compact_subset [TopologicalSpace α] [Bornology α]
    {s t : Set α} (hs : IsBounded s) (ht : IsClosed t) (hsub : t ⊆ s) :
    IsBounded t := by
  apply IsBounded.subset
  exact hs
  exact hsub