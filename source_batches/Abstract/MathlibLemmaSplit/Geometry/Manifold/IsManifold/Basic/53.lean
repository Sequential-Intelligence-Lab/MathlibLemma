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
/-- 54. `IsManifold` is preserved under finite products. -/
lemma IsManifold.pi
    {ι : Type*} [Fintype ι]
    {Hi : ι → Type*} [∀ i, TopologicalSpace (Hi i)]
    {Ei : ι → Type*} [∀ i, NormedAddCommGroup (Ei i)]
    [∀ i, NormedSpace 𝕜 (Ei i)]
    {HiM : ∀ i, Type*} [∀ i, TopologicalSpace (HiM i)]
    [∀ i, ChartedSpace (Hi i) (HiM i)]
    (I : ∀ i, ModelWithCorners 𝕜 (Ei i) (Hi i))
    (n : WithTop ℕ∞)
    [∀ i, IsManifold (I i) n (HiM i)] :
    IsManifold (ModelWithCorners.pi I) n (∀ i, HiM i) := by
  sorry
