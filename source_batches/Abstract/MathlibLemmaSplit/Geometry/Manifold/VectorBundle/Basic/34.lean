import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 35. Invariance of `ContMDiffVectorBundle` under fiberwise isomorphism
lemma Bundle.contMDiffVectorBundle_congr_fiberIso
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (F' : Type*) [NormedAddCommGroup F'] [NormedSpace 𝕜 F']
    (E' : B → Type*)
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)]
    [TopologicalSpace (TotalSpace F' E')] [∀ x, TopologicalSpace (E' x)]
    [FiberBundle F E] [FiberBundle F' E']
    [VectorBundle 𝕜 F E] [VectorBundle 𝕜 F' E']
    [ContMDiffVectorBundle n F E IB]
    (φ : ∀ x, E x ≃L[𝕜] E' x) :
    ContMDiffVectorBundle n F' E' IB := by
  sorry
