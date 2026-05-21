import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 71. Smoothness of composition of bundle morphisms
lemma Bundle.contMDiff_comp_morphism
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B]
    [ChartedSpace HB B] [IsManifold IB n B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (E₁ E₂ E₃ : B → Type*)
    [∀ x, TopologicalSpace (E₁ x)] [∀ x, TopologicalSpace (E₂ x)]
    [∀ x, TopologicalSpace (E₃ x)]
    [TopologicalSpace (TotalSpace F E₁)]
    [TopologicalSpace (TotalSpace F E₂)]
    [TopologicalSpace (TotalSpace F E₃)]
    [FiberBundle F E₁] [FiberBundle F E₂] [FiberBundle F E₃]
    [VectorBundle 𝕜 F E₁] [VectorBundle 𝕜 F E₂] [VectorBundle 𝕜 F E₃]
    [ContMDiffVectorBundle n F E₁ IB]
    [ContMDiffVectorBundle n F E₂ IB]
    [ContMDiffVectorBundle n F E₃ IB]
    (φ₁ : TotalSpace F E₁ → TotalSpace F E₂)
    (φ₂ : TotalSpace F E₂ → TotalSpace F E₃)
    (hφ₁ : ContMDiff (IB.prod 𝓘(𝕜, F)) (IB.prod 𝓘(𝕜, F)) n φ₁)
    (hφ₂ : ContMDiff (IB.prod 𝓘(𝕜, F)) (IB.prod 𝓘(𝕜, F)) n φ₂)
    (projφ₁ : ∀ p, (φ₁ p).proj = p.proj)
    (projφ₂ : ∀ p, (φ₂ p).proj = p.proj) :
    ContMDiff (IB.prod 𝓘(𝕜, F)) (IB.prod 𝓘(𝕜, F)) n (φ₂ ∘ φ₁) := by
  sorry
