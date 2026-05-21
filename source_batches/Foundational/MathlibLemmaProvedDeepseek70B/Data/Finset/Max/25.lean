import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

theorem Finset.min'_eq_min'_image_id {α} [LinearOrder α] {s : Finset α} (hs : s.Nonempty) :
    s.min' hs = (s.image id).min' (hs.image _) := by
  -- Simplify the image of the set under the identity function
  simp_all [Finset.image_id]
  -- Since the image is the same as the original set, the min' remains the same
  <;> rfl