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
/-- 41. If `M` is `C^n` and `N` is `C^n`, then any `C^n` local equivalence is in the groupoid. -/
lemma IsManifold.mem_contDiffGroupoid_of_contDiffOn
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
    (I : ModelWithCorners 𝕜 E H) (n : WithTop ℕ∞)
    [IsManifold I n M]
    (e : OpenPartialHomeomorph H H) :
    (ContDiffOn 𝕜 n e e.source ∧ ContDiffOn 𝕜 n e.symm e.target) →
    e ∈ contDiffGroupoid n I := by
  sorry
