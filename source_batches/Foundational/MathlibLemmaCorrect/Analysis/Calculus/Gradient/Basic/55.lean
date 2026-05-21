import Mathlib

theorem gradientWithin_congr
    {f₁ f₂ : F → 𝕜}
    (h : f₁ =ᶠ[𝓝[s] x] f₂) :
    gradientWithin f₁ s x = gradientWithin f₂ s x := by
  sorry
