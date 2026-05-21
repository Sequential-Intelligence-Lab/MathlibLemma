import Mathlib

theorem HasGradientWithinAt.comp_left
    {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    {g : E → F} {g' : E →L[𝕜] F} {s' : Set E}
    (hg : HasFDerivWithinAt g g' s' x)
    (hf : HasGradientWithinAt f f' s (g x)) :
    HasGradientWithinAt (fun y => f (g y)) ((g'.adjoint) f') s' x := by
  sorry
