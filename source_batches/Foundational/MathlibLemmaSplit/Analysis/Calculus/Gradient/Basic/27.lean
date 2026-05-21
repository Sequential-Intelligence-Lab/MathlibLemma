import Mathlib

theorem HasGradientWithinAt.inv
    {f : F → 𝕜} {g : F}
    (h : HasGradientWithinAt f g s x) (hx : f x ≠ 0) :
    HasGradientWithinAt (fun y => (f y)⁻¹) (- (f x)⁻² • g) s x := by
  sorry
