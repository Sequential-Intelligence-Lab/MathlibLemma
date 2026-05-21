import Mathlib


variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {G : Type*} [NormedAddCommGroup G] [NormedSpace 𝕜 G]
variable {H : Type*} [NormedAddCommGroup H] [NormedSpace 𝕜 H]

open Filter Set Topology
/-- 26. Local inverse constructed from strict derivative is a local homeomorphism on a neighborhood. -/
lemma HasStrictFDerivAt.local_homeomorph_of_equiv
    [CompleteSpace E]
    {f : E → F} {f' : E ≃L[𝕜] F} {x : E}
    (hf : HasStrictFDerivAt f (f' : E →L[𝕜] F) x) :
    ∃ e : LocalHomeomorph E F,
      e.toPartialEquiv = hf.toOpenPartialHomeomorph f
      ∧ x ∈ e.source := by
  sorry
