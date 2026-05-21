import Mathlib

theorem Finset.min'_image_comp {α β γ} [LinearOrder β] [LinearOrder γ]
    {f : α → β} {g : β → γ} (hf : Monotone f) (hg : Monotone g)
    (s : Finset α) (hs : s.Nonempty) :
    (s.image (g ∘ f)).min' (hs.image _) =
      g ((s.image f).min' (hs.image _)) := by
  sorry
