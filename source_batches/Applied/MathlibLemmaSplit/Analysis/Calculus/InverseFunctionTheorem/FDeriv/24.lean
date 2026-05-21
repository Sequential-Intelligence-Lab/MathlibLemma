import Mathlib


variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {G : Type*} [NormedAddCommGroup G] [NormedSpace 𝕜 G]
variable {H : Type*} [NormedAddCommGroup H] [NormedSpace 𝕜 H]

open Filter Set Topology
/-- 25. If `f` is strictly differentiable with invertible derivative at every point of a connected open set,
then `f` is locally a homeomorphism. -/
lemma HasStrictFDerivAt.isLocalHomeomorph_on
    [CompleteSpace E] {f : E → F}
    {s : Set E} (hs : IsOpen s) (hconn : IsConnected s)
    (hf : ∀ x ∈ s, ∃ f' : E ≃L[𝕜] F, HasStrictFDerivAt f (f' : E →L[𝕜] F) x) :
    ∀ x ∈ s, ∃ e : LocalHomeomorph E F, e.isImage x := by
  sorry
