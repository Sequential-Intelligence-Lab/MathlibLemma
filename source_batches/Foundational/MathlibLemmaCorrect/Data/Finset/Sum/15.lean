import Mathlib

lemma disjSum_filter_right {α β} (q : β → Prop) [DecidablePred q]
    (s : Finset α) (t : Finset β) :
    s.disjSum (t.filter q) = (s.disjSum t).filter (Sum.rec (fun _ => True) q) := by
  sorry
