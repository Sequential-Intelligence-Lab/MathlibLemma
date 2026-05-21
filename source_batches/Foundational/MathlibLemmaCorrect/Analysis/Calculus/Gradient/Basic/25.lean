import Mathlib

theorem gradientWithin_mul
    {f g : F → 𝕜} (hf : DifferentiableWithinAt 𝕜 f s x)
    (hg : DifferentiableWithinAt 𝕜 g s x) :
    gradientWithin (fun y => f y * g y) s x =
      g x • gradientWithin f s x + f x • gradientWithin g s x := by
  sorry
