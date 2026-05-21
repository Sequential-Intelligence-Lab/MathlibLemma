import Mathlib

theorem HasGradientWithinAt.linear
    (A : F →L[𝕜] 𝕜) :
    HasGradientWithinAt (fun x => A x) ((toDual 𝕜 F).symm A) s x := by
  sorry
