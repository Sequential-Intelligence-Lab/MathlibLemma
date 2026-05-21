import Mathlib

lemma Filter.map_mono {α β} {m : α → β} {f g : Filter α} (hfg : f ≤ g) :
    Filter.map m f ≤ Filter.map m g := by
  sorry
