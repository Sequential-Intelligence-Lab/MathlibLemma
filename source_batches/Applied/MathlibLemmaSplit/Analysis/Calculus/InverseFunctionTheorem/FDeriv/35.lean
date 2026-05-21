import Mathlib


variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {G : Type*} [NormedAddCommGroup G] [NormedSpace 𝕜 G]
variable {H : Type*} [NormedAddCommGroup H] [NormedSpace 𝕜 H]

open Filter Set Topology
/-- 36. The inverse of an `OpenPartialHomeomorph` is an open map from the target to the source. -/
lemma OpenPartialHomeomorph.isOpenMap_symm_coe
    {E F : Type*} [TopologicalSpace E] [TopologicalSpace F]
    (e : OpenPartialHomeomorph E F) :
    IsOpenMap fun y : e.target => e.symm y := by
  sorry
