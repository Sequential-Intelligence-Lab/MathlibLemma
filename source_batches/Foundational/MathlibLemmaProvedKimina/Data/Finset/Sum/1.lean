import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma disjSum_singleton_right {α β} [DecidableEq (α ⊕ β)]
    (s : Finset α) (b : β) :
    s.disjSum ({b} : Finset β) =
      insert (Sum.inr b) (s.image Sum.inl) := by 
  rw [Finset.disjSum]
  simp [Finset.image_singleton]
  <;> try { aesop }