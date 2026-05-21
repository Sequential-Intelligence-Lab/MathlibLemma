import Mathlib


variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {G : Type*} [NormedAddCommGroup G] [NormedSpace 𝕜 G]
variable {H : Type*} [NormedAddCommGroup H] [NormedSpace 𝕜 H]

open Filter Set Topology
/-- 38. `HasStrictFDerivAt` on a complete space implies uniqueness of the local inverse
as an `OpenPartialHomeomorph`. -/
lemma HasStrictFDerivAt.unique_toOpenPartialHomeomorph
    [CompleteSpace E]
    {f : E → F} {f₁ f₂ : E ≃L[𝕜] F} {x : E}
    (h₁ : HasStrictFDerivAt f (f₁ : E →L[𝕜] F) x)
    (h₂ : HasStrictFDerivAt f (f₂ : E →L[𝕜] F) x) :
    h₁.toOpenPartialHomeomorph f = h₂.toOpenPartialHomeomorph f := by
  sorry
