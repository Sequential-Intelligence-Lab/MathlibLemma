import Mathlib

lemma Filter.EventuallyLE.trans {α β} [LE β] {l : Filter α}
    {f g h : α → β}
    (hfg : f ≤ᶠ[l] g) (hgh : g ≤ᶠ[l] h) :
    f ≤ᶠ[l] h := by
  sorry
