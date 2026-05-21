import Mathlib

lemma Filter.sprod_principal_principal {α β}
    (s : Set α) (t : Set β) :
    (𝓟 s : Filter α) ×ˢ (𝓟 t : Filter β) =
      𝓟 (s ×ˢ t) := by
  sorry
