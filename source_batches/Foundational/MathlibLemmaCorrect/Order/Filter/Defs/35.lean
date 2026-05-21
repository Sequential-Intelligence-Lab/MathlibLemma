import Mathlib

lemma Filter.map_le_iff_le_comap {α β} (f : Filter α) (g : Filter β) (m : α → β) :
    Filter.map m f ≤ g ↔ f ≤ Filter.comap m g := by
  sorry
