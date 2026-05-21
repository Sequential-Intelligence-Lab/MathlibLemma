import Mathlib

lemma disjSum_finsetRange_left {β}
    (n : ℕ) (t : Finset β) :
    (Finset.range n).disjSum t =
      ((Finset.range n).map .inl) ∪ t.map .inr := by
  sorry
