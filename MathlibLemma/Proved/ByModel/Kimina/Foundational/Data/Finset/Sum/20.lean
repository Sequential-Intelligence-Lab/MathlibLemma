import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma disjSum_erase_left {α β} [DecidableEq α] [DecidableEq β]
    (s : Finset α) (t : Finset β) (a : α) :
    (s.erase a).disjSum t = (s.disjSum t).erase (.inl a) := by
  ext x
  simp
  cases x with
  | inl b =>
    simp [Finset.mem_disjSum, Finset.mem_erase]
    all_goals
      try omega
  | inr c =>
    simp [Finset.mem_disjSum, Finset.mem_erase]
    all_goals
      try omega