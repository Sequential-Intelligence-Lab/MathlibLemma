import Mathlib

theorem HasFDerivWithinAt.image_eq_local_subspace_image
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {s : Set E} {x : E} {f : E → F} {f' : E →L[𝕜] F}
    (hf : HasFDerivWithinAt f f' s x) :
    f' '' (tangentConeAt 𝕜 s x) ⊆ tangentConeAt 𝕜 (f '' s) (f x) := by
  sorry
