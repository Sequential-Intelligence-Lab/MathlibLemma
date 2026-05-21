import Mathlib

theorem Finset.min'_image_antitone {α β} [LinearOrder β] {f : α → β}
    (hf : Antitone f) (s : Finset α) (hs : s.Nonempty) :
    (s.image f).min' (hs.image _) = f (s.max' hs) := by
  sorry
