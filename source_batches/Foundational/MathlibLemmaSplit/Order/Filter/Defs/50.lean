import Mathlib

lemma Filter.map_injective {α β} (m : α → β) (hm : Function.Surjective m) :
    Function.Injective (fun f : Filter α => Filter.map m f) := by
  sorry
