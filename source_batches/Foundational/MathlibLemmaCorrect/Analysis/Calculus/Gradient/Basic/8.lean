import Mathlib

theorem HasGradientWithinAt.add
    {f₁ f₂ : F → 𝕜} {g₁ g₂ : F}
    (h₁ : HasGradientWithinAt f₁ g₁ s x) (h₂ : HasGradientWithinAt f₂ g₂ s x) :
    HasGradientWithinAt (fun y => f₁ y + f₂ y) (g₁ + g₂) s x := by
  sorry
