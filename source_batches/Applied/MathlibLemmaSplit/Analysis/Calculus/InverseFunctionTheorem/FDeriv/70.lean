import Mathlib


variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {G : Type*} [NormedAddCommGroup G] [NormedSpace 𝕜 G]
variable {H : Type*} [NormedAddCommGroup H] [NormedSpace 𝕜 H]

open Filter Set Topology
/-- 71. If `f` is strictly differentiable with derivative equal to a projection, then it is locally
constant along the kernel of that projection. -/
lemma HasStrictFDerivAt.locally_constant_on_ker
    {f : E → F} {f' : E →L[𝕜] F} {x : E}
    (hf : HasStrictFDerivAt f f' x)
    (hproj : f'.comp f' = f') :
    ∃ s ∈ 𝓝 x, ∀ y z ∈ s, y - z ∈ f'.ker → f y = f z := by
  sorry
