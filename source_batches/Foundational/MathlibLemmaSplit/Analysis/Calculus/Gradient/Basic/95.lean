import Mathlib

theorem gradient_linear
    (A : F →L[𝕜] 𝕜) :
    ∇ (fun x => A x) x = (toDual 𝕜 F).symm A := by
  sorry
