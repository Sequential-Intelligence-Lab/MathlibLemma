import Mathlib

theorem HasGradientWithinAt.comp_real
    {h : 𝕜 → 𝕜} {h' : 𝕜} (hh : HasDerivAt h h' (f x))
    (hf : HasGradientWithinAt f f' s x) :
    HasGradientWithinAt (fun y => h (f y)) (h' • f') s x := by
  sorry
