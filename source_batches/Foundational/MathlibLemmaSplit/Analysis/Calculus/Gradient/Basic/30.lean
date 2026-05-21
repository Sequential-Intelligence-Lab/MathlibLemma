import Mathlib

theorem HasGradientAt.div
    {f g : F → 𝕜} {gf gg : F}
    (hf : HasGradientAt f gf x) (hg : HasGradientAt g gg x) (hx : g x ≠ 0) :
    HasGradientAt (fun y => f y / g y)
      ((g x)⁻¹ • gf - f x * (g x)⁻² • gg) x := by
  sorry
