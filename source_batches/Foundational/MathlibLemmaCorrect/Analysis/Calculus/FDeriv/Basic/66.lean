import Mathlib

theorem HasStrictFDerivAt.hasFDerivWithinAt_of_subset
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {f : E → F} {f' : E →L[𝕜] F}
    {x : E} {s : Set E}
    (hf : HasStrictFDerivAt f f' x)
    (hs : s ∈ 𝓝 x) :
    HasFDerivWithinAt f f' s x := by
  sorry
