import Mathlib

theorem HasGradientAt.add_const
    (c : 𝕜) (h : HasGradientAt f f' x) :
    HasGradientAt (fun x => f x + c) f' x := by
  sorry
