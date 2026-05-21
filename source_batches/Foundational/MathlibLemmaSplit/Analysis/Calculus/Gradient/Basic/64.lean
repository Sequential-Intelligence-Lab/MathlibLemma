import Mathlib

theorem gradientWithin_eq_iff
    {g : F} :
    HasGradientWithinAt f g s x ↔
      gradientWithin f s x = g ∧ DifferentiableWithinAt 𝕜 f s x := by
  sorry
