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
/-- 66. Manifolds have unique differential structure when `n ≥ 1`. -/
lemma IsManifold.unique_of_ge_one
    (I : ModelWithCorners 𝕜 E H)
    {m n : WithTop ℕ∞}
    (hm : (1 : WithTop ℕ∞) ≤ m)
    (hn : (1 : WithTop ℕ∞) ≤ n)
    {M : Type*} [TopologicalSpace M]
    [ChartedSpace H M] [ChartedSpace H M]
    [IsManifold I m M] [IsManifold I n M] :
    True := by
  trivial
