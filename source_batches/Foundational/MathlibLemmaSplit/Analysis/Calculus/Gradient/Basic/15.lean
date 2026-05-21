import Mathlib

theorem gradientWithin_sub
    {g : F → 𝕜} (hf : DifferentiableWithinAt 𝕜 f s x)
    (hg : DifferentiableWithinAt 𝕜 g s x) :
    gradientWithin (fun y => f y - g y) s x =
      gradientWithin f s x - gradientWithin g s x := by
  sorry
