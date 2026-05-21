import Mathlib

lemma Filter.Tendsto.map_right {α β γ}
    {l₁ : Filter α} {l₂ : Filter β} {f : α → β} {g : β → γ}
    (h : Filter.Tendsto g l₂ l₁) :
    Filter.Tendsto g (Filter.map f l₂) (Filter.map f l₁) := by
  sorry
