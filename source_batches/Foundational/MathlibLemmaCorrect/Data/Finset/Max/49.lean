import Mathlib

theorem Finset.min'_map_toDual {α} [LinearOrder α] {s : Finset α} (hs : s.Nonempty) :
    toDual (s.image ofDual |>.min' (hs.image _)) = s.max' hs := by
  sorry
