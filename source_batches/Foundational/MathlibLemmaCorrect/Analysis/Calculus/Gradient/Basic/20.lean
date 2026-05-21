import Mathlib

theorem gradientWithin_smul_const (hf : DifferentiableWithinAt 𝕜 f s x) (c : 𝕜) :
    gradientWithin (fun y => c • f y) s x = c • gradientWithin f s x := by
  sorry
