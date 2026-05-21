import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem disjSum_image_inl {α β} [DecidableEq (α ⊕ β)] (s : Finset α) (t : Finset β) :
    (s.image Sum.inl) ∪ (t.image Sum.inr) = s.disjSum t := by
  ext x
  simp [Finset.mem_disjSum, Finset.mem_image, Finset.mem_union]
  <;> cases x <;> simp_all
  <;> try { tauto }
