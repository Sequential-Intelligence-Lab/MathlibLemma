import Mathlib

lemma disjSum_univ_right {α β} [Fintype β] (s : Finset α) :
    s.disjSum (Finset.univ : Finset β) =
      s.map .inl ∪ (Finset.univ.map .inr) := by
  sorry
