import Mathlib

lemma disjSum_filter_left {α β} (p : α → Prop) [DecidablePred p]
    (s : Finset α) (t : Finset β)
    [DecidablePred (fun t : Sum α β => Sum.rec p (fun _ => True) t)] :
    (s.filter p).disjSum t = (s.disjSum t).filter (Sum.rec p (fun _ => True)) := by
  classical
  ext x
  cases x with
  | inl a =>
      -- Left elements: predicate is `p a`
      simp [Sum.rec, Finset.disjSum]
  | inr b =>
      -- Right elements: predicate is always `True`
      simp [Sum.rec, Finset.disjSum]
