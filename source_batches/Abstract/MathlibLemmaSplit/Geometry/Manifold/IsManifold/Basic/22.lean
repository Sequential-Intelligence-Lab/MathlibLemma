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
/-- 23. `contDiffGroupoid` is invariant under conjugation by a model with corners. -/
lemma contDiffGroupoid_conj
    (I : ModelWithCorners 𝕜 E H) (n : WithTop ℕ∞)
    (e : OpenPartialHomeomorph H H) :
    e.transGroupoid (contDiffGroupoid n I) =
    contDiffGroupoid n I := by
  sorry
