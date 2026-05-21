import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma toLeft_empty {α} :
    (∅ : Finset (α ⊕ PUnit)).toLeft = (∅ : Finset α) := by
  have h_main : (∅ : Finset (α ⊕ PUnit)).toLeft = (∅ : Finset α) := by
    simp [Finset.ext_iff]
    <;>
    aesop
  exact h_main
