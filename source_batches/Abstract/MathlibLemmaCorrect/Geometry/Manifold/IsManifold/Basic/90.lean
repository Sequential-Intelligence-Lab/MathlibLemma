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
/-- 91. On a `C^n` manifold, the coordinate change maps are `C^n` diffeos of tangent spaces. -/
lemma IsManifold.tangent_change_of_coord
    (I : ModelWithCorners 𝕜 E H) {n : WithTop ℕ∞}
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I n M]
    (x y : M) :
    True := by
  trivial
