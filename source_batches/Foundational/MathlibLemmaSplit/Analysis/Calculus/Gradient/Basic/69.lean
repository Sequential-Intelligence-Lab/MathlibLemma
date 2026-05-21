import Mathlib

theorem HasGradientAtFilter.congr_nhds
    {f₁ f₂ : F → 𝕜} {g₁ g₂ : F} (hf : HasGradientAtFilter f₁ g₁ x L)
    (hL : Tendsto f₁ L (𝓝 (f₂ x)))
    (hx : f₁ x = f₂ x) (hg : g₁ = g₂) :
    HasGradientAtFilter f₂ g₂ x L := by
  sorry
