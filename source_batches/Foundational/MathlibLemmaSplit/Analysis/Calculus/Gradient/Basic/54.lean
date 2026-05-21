import Mathlib

theorem HasGradientAtFilter.congr'
    {f₁ f₂ : F → 𝕜} {g₁ g₂ : F}
    (h : HasGradientAtFilter f₁ g₁ x L)
    (hL : f₁ =ᶠ[L] f₂) (hg : g₁ = g₂) :
    HasGradientAtFilter f₂ g₂ x L := by
  sorry
