import Mathlib

theorem HasGradientAt.neg
    {f : F → 𝕜} {g : F}
    (h : HasGradientAt f g x) :
    HasGradientAt (fun y => - f y) (-g) x := by
  sorry
