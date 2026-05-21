import Mathlib


variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {G : Type*} [NormedAddCommGroup G] [NormedSpace 𝕜 G]
variable {H : Type*} [NormedAddCommGroup H] [NormedSpace 𝕜 H]

open Filter Set Topology
/-- 34. An `OpenPartialHomeomorph` is closed as a map from the source to the target. -/
lemma OpenPartialHomeomorph.closedEmbedding_coe
    {E F : Type*} [TopologicalSpace E] [TopologicalSpace F]
    (e : OpenPartialHomeomorph E F)
    (hc : IsClosed e.source) :
    ClosedEmbedding fun x : e.source => e x := by
  sorry
