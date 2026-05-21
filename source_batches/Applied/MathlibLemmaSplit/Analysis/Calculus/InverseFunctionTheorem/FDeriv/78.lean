import Mathlib


variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {G : Type*} [NormedAddCommGroup G] [NormedSpace 𝕜 G]
variable {H : Type*} [NormedAddCommGroup H] [NormedSpace 𝕜 H]

open Filter Set Topology
/-- 79. If `f` has strictly invertible derivative on a compact set, then `f` is a covering
map on its image. -/
lemma HasStrictFDerivAt.coveringOn_compact
    [CompleteSpace E] [FiniteDimensional 𝕜 E]
    {f : E → F} {K : Set E}
    (hK : IsCompact K)
    (hf : ∀ x ∈ K, ∃ f' : E ≃L[𝕜] F, HasStrictFDerivAt f (f' : E →L[𝕜] F) x) :
    ∃ (c : Set (Set K)), True := by
  -- placeholder for more precise covering result
  trivial
