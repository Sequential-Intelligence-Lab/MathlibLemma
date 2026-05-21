import Mathlib

theorem Finset.max'_image_le_iff {α β} [LinearOrder β] {f : α → β}
    (hf : Monotone f) (s : Finset α) (hs : s.Nonempty) {b : β} :
    (s.image f).max' (hs.image _) ≤ b ↔ ∀ a ∈ s, f a ≤ b := by
  sorry
