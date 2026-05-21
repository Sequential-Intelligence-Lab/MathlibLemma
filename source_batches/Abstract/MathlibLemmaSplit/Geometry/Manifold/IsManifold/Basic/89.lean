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
/-- 90. On a manifold modelled on a real Banach space, tangent spaces inherit a normed structure. -/
lemma TangentSpace.instNormedAddCommGroup
    (I : ModelWithCorners 𝕜 E H)
    [NormedSpace 𝕜 E]
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
    (x : M) :
    NormedAddCommGroup (TangentSpace I x) := by
  classical
  infer_instance
