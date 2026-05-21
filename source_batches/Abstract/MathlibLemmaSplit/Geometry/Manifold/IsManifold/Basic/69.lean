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
/-- 70. For a boundaryless model with corners, the embedding is proper if `H` is locally compact
and `E` is proper. -/
lemma ModelWithCorners.proper_embedding
    (I : ModelWithCorners 𝕜 E H) [I.Boundaryless]
    [LocallyCompactSpace H] [ProperSpace E] :
    ProperMap (I : H → E) := by
  sorry
