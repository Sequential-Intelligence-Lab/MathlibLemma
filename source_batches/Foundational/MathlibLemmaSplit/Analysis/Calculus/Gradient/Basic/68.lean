import Mathlib

theorem gradientWithin_eq_iff_hasGradientWithinAt
    {g : F} (h : DifferentiableWithinAt 𝕜 f s x) :
    gradientWithin f s x = g ↔ HasGradientWithinAt f g s x := by
  sorry
