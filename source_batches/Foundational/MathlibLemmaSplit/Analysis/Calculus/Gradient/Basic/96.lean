import Mathlib

theorem gradientWithin_linear
    (A : F →L[𝕜] 𝕜) :
    gradientWithin (fun x => A x) s x = (toDual 𝕜 F).symm A := by
  sorry
