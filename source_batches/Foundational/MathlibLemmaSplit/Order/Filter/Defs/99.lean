import Mathlib

lemma Filter.lift_mono {α β}
    {f₁ f₂ : Filter α} {g₁ g₂ : Set α → Filter β}
    (hf : f₁ ≤ f₂) (hg : ∀ s, g₁ s ≤ g₂ s) :
    Filter.lift f₁ g₁ ≤ Filter.lift f₂ g₂ := by
  sorry
