import Mathlib

lemma Filter.comap_map_le {α β} (f : Filter α) (m : α → β) :
    Filter.comap m (Filter.map m f) ≤ f := by
  sorry
