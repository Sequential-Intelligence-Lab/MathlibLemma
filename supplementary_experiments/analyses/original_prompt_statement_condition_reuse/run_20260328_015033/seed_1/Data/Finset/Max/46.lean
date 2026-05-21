import Mathlib

theorem Finset.max'_map_ofDual {α} [LinearOrder α] (s : Finset α) (hs : s.Nonempty) :
    (OrderDual.ofDual
      ((s.image (OrderDual.toDual : α → OrderDual α)).max' (hs.image _)))
      = s.min' hs := by
  sorry