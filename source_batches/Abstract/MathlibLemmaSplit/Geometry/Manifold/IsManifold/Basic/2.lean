import Mathlib


/-
All lemmas below are intentionally left with `sorry` proofs. They are meant
as candidates for future additions to mathlib, inspired by the file on
`ModelWithCorners` and `IsManifold`.
-/

variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {E' : Type*} [NormedAddCommGroup E'] [NormedSpace 𝕜 E']
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {H : Type*} [TopologicalSpace H]
variable {H' : Type*} [TopologicalSpace H']
variable {G : Type*} [TopologicalSpace G]

open Set Filter Function Topology
/-- 3. The inverse of a boundaryless model with corners is uniformly continuous if `I` is. -/
lemma ModelWithCorners.uniformContinuous_symm_of_uniformContinuous
    [UniformSpace H] [UniformSpace E]
    (I : ModelWithCorners 𝕜 E H) [I.Boundaryless]
    (hI : UniformContinuous (I : H → E)) :
    UniformContinuous I.symm := by
  sorry
