import Mathlib

theorem HasFDerivAt.comp_closedEmbedding_left
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F G : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    {e : F → G} (he : ClosedEmbedding e)
    {f : E → F} {x : E}
    {f' : E →L[𝕜] F} {e' : F →L[𝕜] G}
    (hf : HasFDerivAt (fun y => e (f y)) e' x)
    (hcomp : e'.comp f' = e') :
    HasFDerivAt f f' x := by
  sorry
