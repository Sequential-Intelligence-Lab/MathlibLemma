import Mathlib

theorem Finset.min_eq_coe_min' {α} [LinearOrder α] {s : Finset α} (hs : s.Nonempty) :
    s.min = (s.min' hs : WithTop α) := by
  sorry
