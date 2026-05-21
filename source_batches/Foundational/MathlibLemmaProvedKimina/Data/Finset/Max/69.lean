import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem Finset.min'_mem_of_subset {α} [LinearOrder α] {s t : Finset α}
    (hs : s.Nonempty) (hst : s ⊆ t) :
    s.min' hs ∈ t := by
  have h1 : s.min' hs ∈ s := by
    apply min'_mem
    all_goals try exact hs
  have h2 : s.min' hs ∈ t := hst h1
  exact h2