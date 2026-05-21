import Mathlib

theorem Finset.max'_subset_image {α β} [LinearOrder β] {f : α → β}
    (s : Finset α) (hs : s.Nonempty) :
    s.max' hs ∈ s.image id := by
  sorry
