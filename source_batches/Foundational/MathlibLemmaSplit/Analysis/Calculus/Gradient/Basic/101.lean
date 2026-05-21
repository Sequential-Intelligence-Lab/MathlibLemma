import Mathlib

theorem HasGradientWithinAt.add_const
    (c : 𝕜) (h : HasGradientWithinAt f f' s x) :
    HasGradientWithinAt (fun x => f x + c) f' s x := by
  sorry
