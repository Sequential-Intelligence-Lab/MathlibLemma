import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


variable {α β γ ι κ : Type*}

open Set Filter Bornology
theorem Bornology.isBounded_diff_of_isCobounded [Bornology α]
    {s t : Set α} (hs : IsBounded s) (ht : IsCobounded t) :
    IsBounded (s \ t) := by
  apply IsBounded.subset hs
  intro x hx
  have h4 : x ∈ s := by
    have h5 : x ∈ s \ t := hx
    exact h5.1
  exact h4