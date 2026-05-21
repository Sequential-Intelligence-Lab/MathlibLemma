import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


variable {α β γ ι κ : Type*}

open Set Filter Bornology
theorem test [Bornology α] {s t : Set α} (hs : IsBounded s) (ht : t.Finite) :
  IsBounded (s \ t) := by
  have h1 : s \ t ⊆ s := by
    intro x hx
    exact hx.1
  exact IsBounded.subset hs h1