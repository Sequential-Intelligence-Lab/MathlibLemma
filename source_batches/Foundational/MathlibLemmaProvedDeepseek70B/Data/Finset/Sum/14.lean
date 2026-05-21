import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma disjSum_filter_left {α β} (p : α → Prop) [DecidablePred p]
    (s : Finset α) (t : Finset β)
    [DecidablePred (fun t : Sum α β => Sum.rec p (fun _ => True) t)] :
    (s.filter p).disjSum t = (s.disjSum t).filter (Sum.rec p (fun _ => True)) := by
  -- Use the fact that two sets are equal if each is a subset of the other.
  apply Finset.ext
  intro x
  -- Consider the cases where x is in the left side or the right side.
  constructor <;> simp_all [Finset.mem_filter, Finset.mem_disjSum, Sum.rec]
  -- For each case, simplify and use logical reasoning to show the equality.
  <;> aesop