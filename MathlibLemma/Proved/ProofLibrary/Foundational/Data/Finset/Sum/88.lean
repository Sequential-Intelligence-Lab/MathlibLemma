import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


open Finset

theorem disjSum_univ_right {α β} [Fintype β] [DecidableEq α] [DecidableEq β]
    (s : Finset α) :
    s.disjSum (Finset.univ : Finset β) =
      (s.image Sum.inl) ∪ (Finset.univ.image Sum.inr) := by 
  ext x
  simp [Finset.mem_disjSum, Finset.mem_image, Finset.mem_union, Finset.mem_univ]
  <;> aesop
