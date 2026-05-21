import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma disjSum_sum_image_inl_inr {α β} [DecidableEq (α ⊕ β)]
    (s : Finset α) (t : Finset β) :
    s.disjSum t = (s.image Sum.inl ∪ t.image Sum.inr) := by
  have h_main : s.disjSum t = (s.image Sum.inl ∪ t.image Sum.inr) := by
    ext x
    simp [Finset.mem_union, Finset.mem_image, Finset.mem_disjSum]
    <;>
    tauto
  
  apply h_main