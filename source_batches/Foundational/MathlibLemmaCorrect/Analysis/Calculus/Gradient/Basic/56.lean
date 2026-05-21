import Mathlib

theorem gradient_congr
    {f₁ f₂ : F → 𝕜}
    (h : f₁ =ᶠ[𝓝 x] f₂) :
    ∇ f₁ x = ∇ f₂ x := by
  sorry
