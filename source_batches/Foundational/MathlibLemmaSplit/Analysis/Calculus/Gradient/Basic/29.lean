import Mathlib

theorem gradientWithin_inv (hf : DifferentiableWithinAt 𝕜 f s x) (hx : f x ≠ 0) :
    gradientWithin (fun y => (f y)⁻¹) s x = - (f x)⁻² • gradientWithin f s x := by
  sorry
