import Mathlib

theorem HasGradientAtFilter.mul
    {f₁ f₂ : F → 𝕜} {g₁ g₂ : F}
    (h₁ : HasGradientAtFilter f₁ g₁ x L) (h₂ : HasGradientAtFilter f₂ g₂ x L) :
    HasGradientAtFilter (fun y => f₁ y * f₂ y)
      (f₂ x • g₁ + f₁ x • g₂) x L := by
  sorry
