import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


variable {α β γ ι κ : Type*}

open Set Filter Bornology
lemma Bornology.isBounded_inter_union [Bornology α]
    {s t u : Set α} (hs : IsBounded s) (ht : IsBounded t) (hu : IsBounded u) :
    IsBounded ((s ∩ t) ∪ u) := by
  have h1 : IsBounded (s ∩ t) := by
    have h2 : s ∩ t ⊆ s := by
      intro x hx
      exact hx.1
    apply IsBounded.subset hs h2
  apply IsBounded.union h1 hu