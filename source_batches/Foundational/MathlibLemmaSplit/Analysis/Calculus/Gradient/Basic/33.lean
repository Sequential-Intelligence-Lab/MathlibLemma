import Mathlib

theorem gradientWithin_div
    {f g : F → 𝕜} (hf : DifferentiableWithinAt 𝕜 f s x)
    (hg : DifferentiableWithinAt 𝕜 g s x)
    (hx : g x ≠ 0) :
    gradientWithin (fun y => f y / g y) s x =
      (g x)⁻¹ • gradientWithin f s x -
        f x * (g x)⁻² • gradientWithin g s x := by
  sorry
