import Mathlib

lemma Filter.Tendsto.const {α β}
    {l₁ : Filter α} {l₂ : Filter β} (b : β) :
    Filter.Tendsto (fun _ : α => b) l₁ (pure b) := by
  sorry
