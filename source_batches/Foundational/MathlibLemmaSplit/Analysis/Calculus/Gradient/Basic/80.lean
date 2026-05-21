import Mathlib

theorem gradientWithin_continuousOn
    (hf : DifferentiableOn 𝕜 f s) :
    ContinuousOn (fun x => gradientWithin f s x) s := by
  sorry
