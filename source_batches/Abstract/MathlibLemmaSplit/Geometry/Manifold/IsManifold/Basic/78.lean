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
/-- 79. On a manifold, the family of chart sources is locally finite if the atlas is countable
and the space is σ-compact. -/
lemma IsManifold.locallyFinite_chart_sources
    (I : ModelWithCorners 𝕜 E H) (n : WithTop ℕ∞)
    {M : Type*} [TopologicalSpace M] [SigmaCompactSpace M] [ChartedSpace H M]
    [IsManifold I n M] (hct : (atlas H M).Countable) :
    LocallyFinite fun e : atlas H M => (e : OpenPartialHomeomorph M H).source := by
  sorry
