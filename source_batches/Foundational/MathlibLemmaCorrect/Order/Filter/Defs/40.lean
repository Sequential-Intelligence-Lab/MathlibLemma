import Mathlib

lemma Filter.comap_mono {α β} (m : α → β) {f g : Filter β} (hfg : f ≤ g) :
    Filter.comap m f ≤ Filter.comap m g := by
  sorry
