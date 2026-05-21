import Mathlib


variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {G : Type*} [NormedAddCommGroup G] [NormedSpace 𝕜 G]
variable {H : Type*} [NormedAddCommGroup H] [NormedSpace 𝕜 H]

open Filter Set Topology
/-- 37. The map underlying an `OpenPartialHomeomorph` is a closed map from the source
to the closure of the target. -/
lemma OpenPartialHomeomorph.isClosedMap_image_closure
    {E F : Type*} [TopologicalSpace E] [TopologicalSpace F]
    (e : OpenPartialHomeomorph E F) :
    IsClosedMap fun x : e.source => e x := by
  sorry
