import Mathlib

theorem HasFDerivAt.comp_self_nhds
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    {f : E → E} {f' : E →L[𝕜] E}
    {x : E}
    (hf : HasFDerivAt f f' x) :
    HasFDerivAt (f ∘ f) (f'.comp f') x := by
  sorry
