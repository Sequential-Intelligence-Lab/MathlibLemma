import Mathlib

theorem HasGradientAt.linear
    (A : F →L[𝕜] 𝕜) :
    HasGradientAt (fun x => A x) ((toDual 𝕜 F).symm A) x := by
  sorry
