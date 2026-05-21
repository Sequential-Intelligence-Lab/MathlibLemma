import Mathlib


variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {G : Type*} [NormedAddCommGroup G] [NormedSpace 𝕜 G]
variable {H : Type*} [NormedAddCommGroup H] [NormedSpace 𝕜 H]

open Filter Set Topology
/-- 88. If a function has strictly invertible derivative at all points, the preimage of a closed set is closed. -/
lemma isClosed_preimage_of_hasStrictFDerivAt_equiv
    [CompleteSpace E]
    {f : E → F} {f' : E → E ≃L[𝕜] F}
    (hf : ∀ x, HasStrictFDerivAt f (f' x : E →L[𝕜] F) x)
    (hcl : IsClosed (Set.univ : Set F)) :
    IsClosed (f ⁻¹' (Set.univ : Set F)) := by
  simpa using isClosed_univ
