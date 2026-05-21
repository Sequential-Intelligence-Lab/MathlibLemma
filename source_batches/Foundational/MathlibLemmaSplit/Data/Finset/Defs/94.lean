import Mathlib

lemma Finset.ssubset_of_subset_union_right {α} [DecidableEq α] {s t : Finset α}
    (h : s ⊆ s ∪ t) (hne : t ≠ ∅) : s ⊂ s ∪ t := by
  sorry
