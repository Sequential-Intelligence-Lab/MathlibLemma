import Mathlib

lemma Filter.Tendsto.comp {α β γ}
    {l₁ : Filter α} {l₂ : Filter β} {l₃ : Filter γ}
    {f : α → β} {g : β → γ}
    (hf : Filter.Tendsto f l₁ l₂)
    (hg : Filter.Tendsto g l₂ l₃) :
    Filter.Tendsto (fun x => g (f x)) l₁ l₃ := by
  sorry
