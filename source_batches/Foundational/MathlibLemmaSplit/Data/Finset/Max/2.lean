import Mathlib

theorem Finset.max'_eq_max'_of_subset {α} [LinearOrder α] {s t : Finset α}
    (hs : s.Nonempty) (ht : t.Nonempty) (h_subset : (s : Set α) = t) :
    s.max' hs = t.max' ht := by
  sorry
