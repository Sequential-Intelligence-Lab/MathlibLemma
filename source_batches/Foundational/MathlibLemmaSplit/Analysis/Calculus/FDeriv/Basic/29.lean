import Mathlib

theorem HasFDerivWithinAt.comp_self_nhdsWithin
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    {f : E → E} {f' : E →L[𝕜] E}
    {s : Set E} {x : E}
    (hf : HasFDerivWithinAt f f' s x) :
    HasFDerivWithinAt (f ∘ f) (f'.comp f') s x := by
  sorry
