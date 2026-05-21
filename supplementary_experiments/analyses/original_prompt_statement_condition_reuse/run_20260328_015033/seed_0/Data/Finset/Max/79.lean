theorem Finset.min'_subset_image {α β} [LinearOrder α] [LinearOrder β] [DecidableEq α]
    {f : α → β} (s : Finset α) (hs : s.Nonempty) :
    s.min' hs ∈ s.image id := by
  sorry