import Mathlib

theorem HasGradientWithinAt.div
    {f g : F → 𝕜} {gf gg : F}
    (hf : HasGradientWithinAt f gf s x) (hg : HasGradientWithinAt g gg s x) (hx : g x ≠ 0) :
    HasGradientWithinAt (fun y => f y / g y)
      ((g x)⁻¹ • gf - f x * (g x)⁻² • gg) s x := by
  sorry
