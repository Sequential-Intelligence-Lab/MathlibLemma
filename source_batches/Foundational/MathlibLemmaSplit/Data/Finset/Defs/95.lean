import Mathlib

lemma Finset.ssubset_of_subset_union_left {α} [DecidableEq α] {s t : Finset α}
    (h : t ⊆ s ∪ t) (hne : s ≠ ∅) : t ⊂ s ∪ t := by
  sorry
