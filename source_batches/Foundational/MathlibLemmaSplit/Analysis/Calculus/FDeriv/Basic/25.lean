import Mathlib

theorem fderivWithin_congr_set'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {s t : Set E} {x : E} {f : E → F}
    (hst : 𝓝[s] x = 𝓝[t] x) :
    fderivWithin 𝕜 f s x = fderivWithin 𝕜 f t x := by
  sorry
