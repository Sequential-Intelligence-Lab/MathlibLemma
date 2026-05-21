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
/-- 98. Tangent space of a manifold modeled on a complex vector space can be viewed as a complex
vector space. -/
lemma TangentSpace.instNormedSpace_complex
    {𝕂 : Type*} [IsROrC 𝕂] [NontriviallyNormedField 𝕂]
    {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕂 E]
    {H : Type*} [TopologicalSpace H]
    (I : ModelWithCorners 𝕂 E H)
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M] (x : M) :
    NormedSpace 𝕂 (TangentSpace I x) := by
  classical
  infer_instance
