import Mathlib

theorem DifferentiableAt.comp_self_nhds
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    {f : E → E} {x : E}
    (hf : DifferentiableAt 𝕜 f x) :
    DifferentiableAt 𝕜 (f ∘ f) x := by
  sorry
