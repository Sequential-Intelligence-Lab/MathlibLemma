import Mathlib

theorem Finset.min'_map_ofDual {α} [LinearOrder α] {s : Finset α} (hs : s.Nonempty) :
    ofDual (s.image toDual |>.min' (hs.image _)) = s.max' hs := by
  sorry
