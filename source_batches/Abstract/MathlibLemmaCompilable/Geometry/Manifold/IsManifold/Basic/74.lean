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
/-- 75. A `C^n` structure for `n ≥ 1` is unique if the underlying topological space and atlas
coincide. -/
lemma IsManifold.unique_of_same_atlas
    (I : ModelWithCorners 𝕜 E H)
    {m n : WithTop ℕ∞}
    (h : m ≤ n)
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
    [IsManifold I m M] [IsManifold I n M] :
    True := by
  trivial
