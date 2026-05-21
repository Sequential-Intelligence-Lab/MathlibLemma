import Mathlib

theorem gradientWithin_neg
    (hf : DifferentiableWithinAt 𝕜 f s x) :
    gradientWithin (fun y => - f y) s x = - gradientWithin f s x := by
  sorry
