import Mathlib

theorem gradientWithin_comp_real
    {h : 𝕜 → 𝕜} (hh : DifferentiableAt 𝕜 h (f x))
    (hf : DifferentiableWithinAt 𝕜 f s x) :
    gradientWithin (fun y => h (f y)) s x =
      (deriv h (f x)) • gradientWithin f s x := by
  sorry
