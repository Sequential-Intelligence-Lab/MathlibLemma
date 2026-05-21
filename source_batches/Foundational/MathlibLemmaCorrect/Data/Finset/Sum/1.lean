import Mathlib

lemma disjSum_singleton_right {α β} (s : Finset α) (b : β) :
    s.disjSum ({b} : Finset β) = insert (.inr b) (s.map .inl) := by
  sorry
