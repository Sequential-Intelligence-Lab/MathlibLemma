import Mathlib

theorem Finset.min'_union_eq_right_of_subset {α} [LinearOrder α]
    {s t : Finset α} (hs : s.Nonempty) (ht : t.Nonempty) (hsub : s ⊆ t)
    (hmin : t.min' ht ∉ s) :
    (s ∪ t).min' (ht.mono (by intro x hx; exact Or.inr hx)) = t.min' ht := by
  sorry
