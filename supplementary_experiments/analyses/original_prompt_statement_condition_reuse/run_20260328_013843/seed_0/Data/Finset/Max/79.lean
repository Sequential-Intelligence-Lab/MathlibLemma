theorem Finset.min'_subset_image {α β} [DecidableEq α] [LinearOrder α] [LinearOrder β]
    (f : α → β) (s : Finset α) (hs : s.Nonempty) :
    s.min' hs ∈ s.image id := by
  sorry