import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 37. Smoothness of fiber product of two C^n bundles
lemma Bundle.contMDiffVectorBundle_fiberProd
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [TopologicalSpace B']
    [ChartedSpace HB B] [ChartedSpace HB B']
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (E₁ : B → Type*) (E₂ : B' → Type*)
    [∀ x, TopologicalSpace (E₁ x)] [∀ x, TopologicalSpace (E₂ x)]
    [TopologicalSpace (TotalSpace F E₁)] [TopologicalSpace (TotalSpace F E₂)]
    [FiberBundle F E₁] [FiberBundle F E₂]
    [VectorBundle 𝕜 F E₁] [VectorBundle 𝕜 F E₂]
    [ContMDiffVectorBundle n F E₁ IB] [ContMDiffVectorBundle n F E₂ IB]
    (f : B → B') (hf : ContMDiff IB IB n f) :
    ContMDiffVectorBundle n F (fun x : B ↦ E₁ x × E₂ (f x)) IB := by
  sorry
