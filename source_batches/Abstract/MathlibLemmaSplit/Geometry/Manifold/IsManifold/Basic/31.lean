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
/-- 32. Restriction of a `C^n` local equivalence to an open subset is still `C^n`. -/
lemma contDiffGroupoid_restrict_openPartialHomeomorph
    (I : ModelWithCorners 𝕜 E H) (n : WithTop ℕ∞)
    (e : OpenPartialHomeomorph H H) {s : Set H}
    (hs : IsOpen s) :
    OpenPartialHomeomorph.restrict e s ∈ contDiffGroupoid n I := by
  sorry
