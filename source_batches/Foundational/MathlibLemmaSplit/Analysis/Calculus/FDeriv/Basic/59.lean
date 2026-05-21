import Mathlib

theorem DifferentiableWithinAt.comp_closedEmbedding_right
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F G : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    {e : E → F} (he : ClosedEmbedding e)
    {f : F → G} {s : Set E} {x : E}
    (hf : DifferentiableWithinAt 𝕜 (fun y => f (e y)) s x) :
    DifferentiableWithinAt 𝕜 f (e '' s) (e x) := by
  sorry
