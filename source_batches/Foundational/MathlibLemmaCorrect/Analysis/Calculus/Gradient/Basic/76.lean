import Mathlib

theorem HasGradientWithinAt.comp_hasFDerivWithinAt
    {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    {g : E → F} {g' : E →L[𝕜] F} {s' : Set E}
    (hg : HasFDerivWithinAt g g' s' x)
    (hf : HasGradientWithinAt f f' (g '' s') (g x)) :
    HasFDerivWithinAt (fun y => f (g y)) ((toDual 𝕜 F f').comp g') s' x := by
  sorry
