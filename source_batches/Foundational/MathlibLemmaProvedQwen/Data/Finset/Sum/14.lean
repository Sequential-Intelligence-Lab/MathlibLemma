import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma disjSum_filter_left {α β} (p : α → Prop) [DecidablePred p]
    (s : Finset α) (t : Finset β)
    [DecidablePred (fun t : Sum α β => Sum.rec p (fun _ => True) t)] :
    (s.filter p).disjSum t = (s.disjSum t).filter (Sum.rec p (fun _ => True)) := by
  ext x
  cases x
  · -- Case: x = Sum.inl a
    simp [Finset.mem_filter, Sum.rec]
  · -- Case: x = Sum.inr b
    simp [Finset.mem_filter, Sum.rec]