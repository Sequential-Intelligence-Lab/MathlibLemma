import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma disjSum_filter_right_eq {α β} (q : β → Prop) [DecidablePred q]
    (s : Finset α) (t : Finset β)
    [DecidablePred (fun x : Sum α β =>
      match x with
      | Sum.inl _ => True
      | Sum.inr b => q b)] :
    s.disjSum (t.filter q) =
      (s.disjSum t).filter
        (fun x => match x with
          | Sum.inl _ => True
          | Sum.inr b => q b) := by
  ext x
  simp [Finset.mem_disjSum, Finset.mem_filter]
  <;> cases x <;> simp
  <;> tauto