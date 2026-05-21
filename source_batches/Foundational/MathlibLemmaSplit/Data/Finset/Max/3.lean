import Mathlib

theorem Finset.min'_eq_min'_of_subset {α} [LinearOrder α] {s t : Finset α}
    (hs : s.Nonempty) (ht : t.Nonempty) (h_subset : (s : Set α) = t) :
    s.min' hs = t.min' ht := by
  sorry
