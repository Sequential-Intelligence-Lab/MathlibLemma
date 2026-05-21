import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 82. Characterization of smooth morphism via local trivializations
lemma Bundle.morphism_contMDiff_iff_trivialization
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
    (projφ : ∀ p, (φ p).proj = p.proj) :
    (ContMDiff (IB.prod 𝓘(𝕜, F)) (IB.prod 𝓘(𝕜, F)) n φ) ↔
    ∀ (e₁ : Trivialization F (π F E₁)) (e₂ : Trivialization F (π F E₂))
      [MemTrivializationAtlas e₁] [MemTrivializationAtlas e₂],
      ContMDiffOn (IB.prod 𝓘(𝕜, F)) (IB.prod 𝓘(𝕜, F)) n
        (fun p ↦ e₂ (φ (e₁.toOpenPartialHomeomorph.symm p)))
        (e₁.target ∩ e₂.source) := by
  sorry
