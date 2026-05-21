import Mathlib

theorem HasGradientAt.comp_real
    {h : 𝕜 → 𝕜} {h' : 𝕜} (hh : HasDerivAt h h' (f x))
    (hf : HasGradientAt f f' x) :
    HasGradientAt (fun y => h (f y)) (h' • f') x := by
  sorry
