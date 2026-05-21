import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma disjSum_filter_left_eq {α β} (p : α → Prop) [DecidablePred p]
    (s : Finset α) (t : Finset β)
    [DecidablePred fun x : Sum α β =>
      match x with
      | Sum.inl a => p a
      | Sum.inr _ => True] :
    (s.filter p).disjSum t =
      (s.disjSum t).filter
        (fun x => match x with
          | Sum.inl a => p a
          | Sum.inr _ => True) := by
  ext x
  cases x with
  | inl a =>
    simp [Finset.mem_disjSum, Finset.mem_filter]
    all_goals try { tauto }
  | inr b =>
    simp [Finset.mem_disjSum, Finset.mem_filter]
    all_goals try { tauto }