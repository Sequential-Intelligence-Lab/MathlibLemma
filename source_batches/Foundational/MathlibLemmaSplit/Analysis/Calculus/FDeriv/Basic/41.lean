import Mathlib

theorem DifferentiableAt.closure_eqOn_fderivWithin
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {s : Set E} {x : E} {f : E → F}
    (hf : DifferentiableOn 𝕜 f s)
    (hx : x ∈ closure s)
    (hxs : UniqueDiffWithinAt 𝕜 s x) :
    fderivWithin 𝕜 f s x = fderiv 𝕜 f x := by
  sorry
