import Mathlib

lemma Filter.comap_principal {α β} (m : α → β) (s : Set β) :
    Filter.comap m (𝓟 s : Filter β) =
      𝓟 (m ⁻¹' s) := by
  sorry
