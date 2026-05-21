import Mathlib

theorem Finset.min'_image_ge_iff {α β} [Preorder α] [LinearOrder β] [DecidableEq β]
    {f : α → β} (hf : Monotone f) (s : Finset α) (hs : s.Nonempty) {b : β} :
    b ≤ (s.image f).min' (hs.image _) ↔ ∀ a ∈ s, b ≤ f a := by
  sorry