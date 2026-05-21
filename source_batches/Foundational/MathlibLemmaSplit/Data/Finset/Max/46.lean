import Mathlib

theorem Finset.max'_map_ofDual {α} [LinearOrder α] {s : Finset α} (hs : s.Nonempty) :
    ofDual (s.image toDual |>.max' (hs.image _)) = s.min' hs := by
  sorry
