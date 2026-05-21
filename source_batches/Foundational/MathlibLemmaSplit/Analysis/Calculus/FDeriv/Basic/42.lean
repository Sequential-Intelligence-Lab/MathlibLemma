import Mathlib

theorem DifferentiableOn.fderivWithin_eq_fderiv_on_closed_subset
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {s t : Set E} {f : E → F} {x : E}
    (hf : DifferentiableOn 𝕜 f t)
    (hst : s ⊆ t)
    (hs : IsClosed s)
    (hx : x ∈ s)
    (hxs : UniqueDiffWithinAt 𝕜 s x) :
    fderivWithin 𝕜 f s x = fderivWithin 𝕜 f t x := by
  sorry
