import Mathlib

lemma Filter.EventuallyEq.comp_tendsto {α β γ}
    {l₁ : Filter α} {l₂ : Filter β} {f g : β → γ} {h : α → β}
    (heq : f =ᶠ[l₂] g) (ht : Filter.Tendsto h l₁ l₂) :
    (fun x => f (h x)) =ᶠ[l₁] fun x => g (h x) := by
  sorry
