import Mathlib

lemma disjSum_filter_left_eq {α β} (p : α → Prop) [DecidablePred p]
    (s : Finset α) (t : Finset β) :
    (s.filter p).disjSum t =
      (s.disjSum t).filter fun x => match x with | .inl a => p a | .inr _ => True := by
  sorry
