import Mathlib

theorem Finset.max'_image_comp {α β γ} [LinearOrder β] [LinearOrder γ]
    {f : α → β} {g : β → γ} (hf : Monotone f) (hg : Monotone g)
    (s : Finset α) (hs : s.Nonempty) :
    (s.image (g ∘ f)).max' (hs.image _) =
      g ((s.image f).max' (hs.image _)) := by
  sorry
