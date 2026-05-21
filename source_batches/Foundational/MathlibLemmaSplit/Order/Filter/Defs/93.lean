import Mathlib

lemma Filter.IsCobounded.mono {α} {r₁ r₂ : α → α → Prop} (f : Filter α)
    (h : ∀ x y, r₂ x y → r₁ x y)
    (hb : Filter.IsCobounded r₁ f) :
    Filter.IsCobounded r₂ f := by
  sorry
