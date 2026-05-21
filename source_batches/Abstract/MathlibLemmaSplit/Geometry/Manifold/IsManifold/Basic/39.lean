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
/-- 40. Membership in maximal atlas is stable under restriction of charts. -/
lemma IsManifold.mem_maximalAtlas_restrict
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
    (I : ModelWithCorners 𝕜 E H) (n : WithTop ℕ∞)
    [IsManifold I n M] {e : OpenPartialHomeomorph M H}
    (he : e ∈ IsManifold.maximalAtlas I n M) (s : Set M) :
    e.restrict s ∈ IsManifold.maximalAtlas I n M := by
  sorry
