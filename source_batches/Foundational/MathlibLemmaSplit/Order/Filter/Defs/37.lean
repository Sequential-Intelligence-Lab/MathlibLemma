import Mathlib

lemma Filter.map_principal {α β} (m : α → β) (s : Set α) :
    Filter.map m (𝓟 s : Filter α) = 𝓟 (m '' s) := by
  sorry
