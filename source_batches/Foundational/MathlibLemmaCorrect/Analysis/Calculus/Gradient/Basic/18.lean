import Mathlib

theorem HasGradientWithinAt.smul_const
    {c : 𝕜}
    (h : HasGradientWithinAt f f' s x) :
    HasGradientWithinAt (fun y => c • f y) (c • f') s x := by
  sorry
