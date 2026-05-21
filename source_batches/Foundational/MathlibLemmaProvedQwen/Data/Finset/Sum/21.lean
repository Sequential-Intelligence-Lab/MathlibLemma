import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma disjSum_erase_right {α β} [DecidableEq α] [DecidableEq β]
    (s : Finset α) (t : Finset β) (b : β) :
    s.disjSum (t.erase b) = (s.disjSum t).erase (.inr b) := by
  apply Finset.ext
  intro x
  cases x
  · simp [Finset.mem_disjSum, Finset.mem_erase, Sum.inl_ne_inr]
  · simp [Finset.mem_disjSum, Finset.mem_erase, Sum.inr.inj_iff]