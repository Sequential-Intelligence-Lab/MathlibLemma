import Mathlib

lemma Finset.image_mono {α β} [DecidableEq α]
    {f : α → β} {s t : Finset α} (h : s ⊆ t) :
    s.image f ⊆ t.image f := by
  sorry
