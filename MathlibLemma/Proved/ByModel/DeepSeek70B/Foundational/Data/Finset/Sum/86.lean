import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma toRight_range_inr {β} :
    ((∅ : Finset (PUnit ⊕ β))).toRight = (∅ : Finset β) := by
  -- Use the image_empty lemma to show that the image of the empty set under toRight is empty.
  simp [Finset.toRight]
  -- The `simp` tactic simplifies the expression using the definition of toRight and the image_empty lemma.
  -- This directly results in the conclusion that toRight ∅ = ∅.
  <;> rfl