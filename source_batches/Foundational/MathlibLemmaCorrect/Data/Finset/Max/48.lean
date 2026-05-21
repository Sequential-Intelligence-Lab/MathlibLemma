import Mathlib

theorem Finset.max'_map_toDual {α} [LinearOrder α] {s : Finset α} (hs : s.Nonempty) :
    toDual (s.image ofDual |>.max' (hs.image _)) = s.min' hs := by
  sorry
