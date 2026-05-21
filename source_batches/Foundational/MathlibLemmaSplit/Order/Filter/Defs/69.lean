import Mathlib

lemma Filter.EventuallyLE.mono {α β} [LE β] {l : Filter α}
    {f g h : α → β}
    (hfg : f ≤ᶠ[l] g) (h : ∀ x, g x ≤ h x) :
    f ≤ᶠ[l] h := by
  sorry
