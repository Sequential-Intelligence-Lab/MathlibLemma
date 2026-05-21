import Mathlib

lemma Filter.comap_injective {α β} (m : α → β) (hm : Function.Injective m) :
    Function.Injective (fun f : Filter β => Filter.comap m f) := by
  sorry
