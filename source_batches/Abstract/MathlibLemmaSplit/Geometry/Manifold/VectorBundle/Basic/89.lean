import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 90. Smoothness of the fiberwise linearization of a bundle morphism
lemma Bundle.contMDiff_fiberwise_linearization
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B] [IsManifold IB (⊤ : WithTop ℕ∞) B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (E₁ E₂ : B → Type*) [∀ x, TopologicalSpace (E₁ x)] [∀ x, TopologicalSpace (E₂ x)]
    [TopologicalSpace (TotalSpace F E₁)] [TopologicalSpace (TotalSpace F E₂)]
    [FiberBundle F E₁] [FiberBundle F E₂]
    [VectorBundle 𝕜 F E₁] [VectorBundle 𝕜 F E₂]
    [ContMDiffVectorBundle (⊤ : WithTop ℕ∞) F E₁ IB]
    [ContMDiffVectorBundle (⊤ : WithTop ℕ∞) F E₂ IB]
    (φ : TotalSpace F E₁ → TotalSpace F E₂)
    (projφ : ∀ p, (φ p).proj = p.proj)
    (hφ : ContMDiff (IB.prod 𝓘(𝕜, F)) (IB.prod 𝓘(𝕜, F)) ⊤ φ) :
    ContMDiff IB 𝓘(𝕜, E₁ _ →L[𝕜] E₂ _) ⊤
      (fun x ↦
        Classical.choice (Classical.decEq (E₁ x →L[𝕜] E₂ x))) := by
  sorry
