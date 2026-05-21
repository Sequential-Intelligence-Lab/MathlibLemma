import Mathlib

lemma Filter.bind_mono {α β}
    {f₁ f₂ : Filter α} {g₁ g₂ : α → Filter β}
    (hf : f₁ ≤ f₂) (hg : ∀ a, g₁ a ≤ g₂ a) :
    Filter.bind f₁ g₁ ≤ Filter.bind f₂ g₂ := by
  sorry
