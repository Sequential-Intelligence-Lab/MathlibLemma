import Mathlib

lemma Filter.map_const {α β} (f : Filter α) (b : β) :
    Filter.map (fun _ : α => b) f = (pure b : Filter β) := by
  sorry
