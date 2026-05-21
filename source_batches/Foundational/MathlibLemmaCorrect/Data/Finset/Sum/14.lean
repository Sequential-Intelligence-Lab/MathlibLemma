import Mathlib

lemma disjSum_filter_left {α β} (p : α → Prop) [DecidablePred p]
    (s : Finset α) (t : Finset β) :
    (s.filter p).disjSum t = (s.disjSum t).filter (Sum.rec p (fun _ => True)) := by
  sorry
