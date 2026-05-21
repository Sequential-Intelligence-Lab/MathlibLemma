import Mathlib

theorem Finset.max'_union_eq_left_of_subset {α} [LinearOrder α]
    {s t : Finset α} (hs : s.Nonempty) (ht : t.Nonempty) (hsub : t ⊆ s)
    (hmax : s.max' hs ∉ t) :
    (s ∪ t).max' (hs.mono (by intro x hx; exact Or.inl hx)) = s.max' hs := by
  sorry
