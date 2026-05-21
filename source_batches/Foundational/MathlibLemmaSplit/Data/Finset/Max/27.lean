import Mathlib

theorem Finset.min'_image_eq_of_injective {α β} [LinearOrder β] {f : α → β}
    (hf : Function.Injective f) (s : Finset α) (hs : s.Nonempty) :
    (s.image f).min' (hs.image _) = f (s.min' hs) := by
  sorry
