import Mathlib

lemma Finset.subset_of_eq_of_subset' {α} {s t u : Finset α}
    (h : (s : Set α) = t) (h' : t ⊆ (u : Set α)) : s ⊆ u := by
  sorry
