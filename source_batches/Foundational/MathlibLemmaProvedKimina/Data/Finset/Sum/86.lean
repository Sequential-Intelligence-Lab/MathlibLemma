import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem toRight_range_inr {β} [DecidableEq β] :
    ((∅ : Finset (PUnit ⊕ β))).toRight = (∅ : Finset β) := by 
  simp [Finset.toRight, Finset.image]