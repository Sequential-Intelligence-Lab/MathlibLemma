import Mathlib

theorem HasGradientAt.inv
    {f : F → 𝕜} {g : F}
    (h : HasGradientAt f g x) (hx : f x ≠ 0) :
    HasGradientAt (fun y => (f y)⁻¹) (- (f x)⁻² • g) x := by
  sorry
