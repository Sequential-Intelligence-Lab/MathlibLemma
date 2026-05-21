import Mathlib

lemma disjSum_finsetRange_right {α}
    (s : Finset α) (n : ℕ) :
    s.disjSum (Finset.range n) =
      s.map .inl ∪ (Finset.range n).map .inr := by
  sorry
