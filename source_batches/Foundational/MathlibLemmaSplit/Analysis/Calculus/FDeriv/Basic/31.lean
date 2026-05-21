import Mathlib

theorem DifferentiableWithinAt.comp_self_nhdsWithin
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    {f : E → E} {s : Set E} {x : E}
    (hf : DifferentiableWithinAt 𝕜 f s x) :
    DifferentiableWithinAt 𝕜 (f ∘ f) s x := by
  sorry
