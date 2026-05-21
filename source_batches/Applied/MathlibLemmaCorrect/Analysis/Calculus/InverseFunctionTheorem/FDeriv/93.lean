import Mathlib


variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {G : Type*} [NormedAddCommGroup G] [NormedSpace 𝕜 G]
variable {H : Type*} [NormedAddCommGroup H] [NormedSpace 𝕜 H]

open Filter Set Topology
/-- 94. If `f` has strictly invertible derivative at `x`, then `f` is a local homeomorphism at `x`. -/
lemma HasStrictFDerivAt.isLocalHomeomorphAt
    [CompleteSpace E]
    {f : E → F} {f' : E ≃L[𝕜] F}
    {x : E}
    (hf : HasStrictFDerivAt f (f' : E →L[𝕜] F) x) :
    ∃ e : LocalHomeomorph E F, x ∈ e.source ∧ e.toPartialEquiv = hf.toOpenPartialHomeomorph f := by
  sorry
