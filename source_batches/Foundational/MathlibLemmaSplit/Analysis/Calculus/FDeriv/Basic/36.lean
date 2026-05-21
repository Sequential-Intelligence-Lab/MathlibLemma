import Mathlib

theorem HasFDerivWithinAt.comp_tendsto_image_inter'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E E' F : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup E'] [NormedSpace 𝕜 E']
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {s : Set E} {u : Set E'} {g : E → E'} {g' : E →L[𝕜] E'}
    {f : E' → F} {f' : E' →L[𝕜] F} {x : E}
    (hg : HasFDerivWithinAt g g' s x)
    (hf : HasFDerivWithinAt f f' (g '' s ∩ u) (g x))
    (hx : g x ∈ u) :
    HasFDerivWithinAt (fun y => f (g y)) (f'.comp g') s x := by
  sorry
