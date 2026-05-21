import Mathlib

lemma Filter.map_comap_le {α β} (f : Filter β) (m : α → β) :
    Filter.map m (Filter.comap m f) ≤ f := by
  sorry
