import Mathlib

theorem Finset.max'_image_eq_of_injective {α β} [LinearOrder β] {f : α → β}
    (hf : Function.Injective f) (s : Finset α) (hs : s.Nonempty) :
    (s.image f).max' (hs.image _) = f (s.max' hs) := by
  sorry
