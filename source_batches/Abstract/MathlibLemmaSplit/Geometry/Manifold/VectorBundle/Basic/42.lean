import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 43. Smoothness of wedge sum of vector bundles along smooth identification of fibers
lemma Bundle.contMDiffVectorBundle_wedge
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B]
    (F₁ F₂ : Type*) [NormedAddCommGroup F₁] [NormedAddCommGroup F₂]
    [NormedSpace 𝕜 F₁] [NormedSpace 𝕜 F₂]
    (E₁ : B → Type*) (E₂ : B → Type*)
    [∀ x, TopologicalSpace (E₁ x)] [∀ x, TopologicalSpace (E₂ x)]
    [TopologicalSpace (TotalSpace F₁ E₁)] [TopologicalSpace (TotalSpace F₂ E₂)]
    [FiberBundle F₁ E₁] [FiberBundle F₂ E₂]
    [VectorBundle 𝕜 F₁ E₁] [VectorBundle 𝕜 F₂ E₂]
    [ContMDiffVectorBundle n F₁ E₁ IB] [ContMDiffVectorBundle n F₂ E₂ IB]
    (φ : ∀ x, E₁ x ≃L[𝕜] E₂ x) :
    ContMDiffVectorBundle n F₁ (fun x ↦ E₁ x) IB := by
  sorry
