import Mathlib

theorem DifferentiableAt.comp_closedEmbedding_nhds
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F G : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    {e : F → G} (he : ClosedEmbedding e)
    {f : E → F} {x : E}
    (hf : DifferentiableAt 𝕜 (fun y => e (f y)) x) :
    DifferentiableAt 𝕜 f x := by
  sorry
