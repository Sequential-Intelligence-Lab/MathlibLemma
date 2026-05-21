import Mathlib

theorem HasFDerivAtFilter.comp_closedEmbedding_left
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F G : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    {e : F → G} (he : ClosedEmbedding e)
    {f : E → F} {x : E} {L : Filter E}
    {f' : E →L[𝕜] F} {e' : F →L[𝕜] G}
    (hf : HasFDerivAtFilter (fun y => e (f y)) e' x L)
    (hcomp : e'.comp f' = e') :
    HasFDerivAtFilter f f' x L := by
  sorry
