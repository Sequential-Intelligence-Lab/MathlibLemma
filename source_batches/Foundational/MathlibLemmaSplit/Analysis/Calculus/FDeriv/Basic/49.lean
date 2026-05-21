import Mathlib

theorem HasFDerivWithinAt.comp_closedEmbedding_left
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F G : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    {e : F → G} (he : ClosedEmbedding e)
    {f : E → F} {x : E} {s : Set E}
    {f' : E →L[𝕜] F} {e' : F →L[𝕜] G}
    (hf : HasFDerivWithinAt (fun y => e (f y)) e' s x)
    (hcomp : e'.comp f' = e') :
    HasFDerivWithinAt f f' s x := by
  sorry
