import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma toRight_range_inr {β} :
    ((∅ : Finset (PUnit ⊕ β))).toRight = (∅ : Finset β) := by
  have h_main : ((∅ : Finset (PUnit ⊕ β))).toRight = (∅ : Finset β) := by
    simp [Finset.toRight]
    <;>
    aesop
  
  apply h_main
