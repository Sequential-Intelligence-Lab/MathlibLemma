import Mathlib

theorem HasGradientWithinAt.neg
    {f : F → 𝕜} {g : F}
    (h : HasGradientWithinAt f g s x) :
    HasGradientWithinAt (fun y => - f y) (-g) s x := by
  sorry
