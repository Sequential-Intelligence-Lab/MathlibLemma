import Mathlib

lemma Filter.IsBounded.mono {α} {r₁ r₂ : α → α → Prop} (f : Filter α)
    (h : ∀ x y, r₁ x y → r₂ x y)
    (hb : Filter.IsBounded r₁ f) :
    Filter.IsBounded r₂ f := by
  sorry
