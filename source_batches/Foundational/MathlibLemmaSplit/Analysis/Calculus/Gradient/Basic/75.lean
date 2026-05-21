import Mathlib

theorem HasGradientAt.comp_hasFDerivAt
    {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    {g : E → F} {g' : E →L[𝕜] F}
    (hg : HasFDerivAt g g' x)
    (hf : HasGradientAt f f' (g x)) :
    HasFDerivAt (fun y => f (g y)) ((toDual 𝕜 F f').comp g') x := by
  sorry
