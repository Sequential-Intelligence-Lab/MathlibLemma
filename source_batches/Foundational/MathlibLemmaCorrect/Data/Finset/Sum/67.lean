import Mathlib

lemma disjSum_filter_right_eq {α β} (q : β → Prop) [DecidablePred q]
    (s : Finset α) (t : Finset β) :
    s.disjSum (t.filter q) =
      (s.disjSum t).filter fun x => match x with | .inl _ => True | .inr b => q b := by
  sorry
