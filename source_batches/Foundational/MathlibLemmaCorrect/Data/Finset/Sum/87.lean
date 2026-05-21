import Mathlib

lemma disjSum_univ_left {α β} [Fintype α] (t : Finset β) :
    (Finset.univ : Finset α).disjSum t =
      (Finset.univ.map .inl) ∪ t.map .inr := by
  sorry
