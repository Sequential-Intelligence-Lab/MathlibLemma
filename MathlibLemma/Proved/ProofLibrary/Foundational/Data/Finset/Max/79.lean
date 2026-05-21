import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem Finset.min'_subset_image {α} [LinearOrder α] [DecidableEq α]
    (s : Finset α) (hs : s.Nonempty) :
    s.min' hs ∈ s.image id := by
  have h1 : s.image id = s := by
    simp
  rw [h1]
  apply Finset.min'_mem
  all_goals try tauto
