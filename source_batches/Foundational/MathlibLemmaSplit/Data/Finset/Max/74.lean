import Mathlib

theorem Finset.max'_disjoint_union {α} [LinearOrder α] [DecidableEq α]
    {s t : Finset α} (hs : s.Nonempty) (ht : t.Nonempty) (hdis : Disjoint s t) :
    (s ∪ t).max' (hs.mono (by intro x hx; exact Or.inl hx)) =
      max (s.max' hs) (t.max' ht) := by
  sorry
