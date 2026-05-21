import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 81. Smoothness of composition of section with bundle morphism
lemma Bundle.contMDiff_section_comp_morphism
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B]
    [ChartedSpace HB B]
    [IsManifold IB n B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (E₁ E₂ : B → Type*) [∀ x, TopologicalSpace (E₁ x)] [∀ x, TopologicalSpace (E₂ x)]
    [TopologicalSpace (TotalSpace F E₁)] [TopologicalSpace (TotalSpace F E₂)]
    [FiberBundle F E₁] [FiberBundle F E₂]
    [VectorBundle 𝕜 F E₁] [VectorBundle 𝕜 F E₂]
    [ContMDiffVectorBundle n F E₁ IB] [ContMDiffVectorBundle n F E₂ IB]
    (φ : TotalSpace F E₁ → TotalSpace F E₂)
    (hφ : ContMDiff (IB.prod 𝓘(𝕜, F)) (IB.prod 𝓘(𝕜, F)) n φ)
    (projφ : ∀ p, (φ p).proj = p.proj)
    (s : ∀ x, E₁ x)
    (hs : ContMDiff IB (IB.prod 𝓘(𝕜, F)) n (fun x ↦ Bundle.TotalSpace.mk' F x (s x))) :
    ContMDiff IB (IB.prod 𝓘(𝕜, F)) n
      (fun x ↦ φ (Bundle.TotalSpace.mk' F x (s x))) := by
  sorry
