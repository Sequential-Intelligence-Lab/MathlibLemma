import Mathlib

lemma disjSum_singleton_left {α β} (a : α) (t : Finset β) :
    ({a} : Finset α).disjSum t = insert (.inl a) (t.map .inr) := by
  sorry
