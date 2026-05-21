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
variable {H : Type*} [NormedAddCommGroup H] [NormedSpace 𝕜 H]
variable {H' : Type*} [NormedAddCommGroup H'] [NormedSpace 𝕜 H']
variable {G : Type*} [TopologicalSpace G]

open Set Filter Function Topology

/-- 67. Manifolds with corners over the same model vector space are compatible if charts are
`C^n`. -/
lemma IsManifold.compatible_models
    (I J : ModelWithCorners 𝕜 E H)
    (n : WithTop ℕ∞)
    (hIJ : ∀ x : H, ContDiff 𝕜 n (J.symm ∘ I) ∧ ContDiff 𝕜 n (I.symm ∘ J)) :
    True := by
  sorry