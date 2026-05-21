import Mathlib

lemma Filter.bind_principal {α β} (f : Filter α) (g : α → Set β) :
    Filter.bind f (fun a => 𝓟 (g a)) =
      Filter.lift f (fun s => 𝓟 (⋃ a ∈ s, g a)) := by
  sorry
