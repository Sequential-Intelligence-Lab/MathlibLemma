import Mathlib


variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {G : Type*} [NormedAddCommGroup G] [NormedSpace 𝕜 G]
variable {H : Type*} [NormedAddCommGroup H] [NormedSpace 𝕜 H]
variable {X : Type*} [TopologicalSpace X]
variable {Y : Type*} [TopologicalSpace Y]
variable {Z : Type*} [TopologicalSpace Z]

variable {ι : Type*}

/-! ## Basic filter / topology lemmas -/
lemma contMDiffWithinAt_const_of_subsingleton
    {n : WithTop ℕ} {s : Set M} {f : M → N}
    [Subsingleton N] (x : M) :
    ContMDiffWithinAt I I n f s x := by
  sorry

/-! ## Tangent bundles and vector fields -/

open Manifold

variable {I' : ModelWithCorners 𝕜 E₁ H₁}
variable [IsManifold I 2 M]
