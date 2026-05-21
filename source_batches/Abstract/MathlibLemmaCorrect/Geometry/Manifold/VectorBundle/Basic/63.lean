import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 64. Smoothness of coordinate change on tangent bundle
lemma Trivialization.contMDiffOn_tangent_coordChange
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B]
    [ChartedSpace HB B] [IsManifold IB n B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)]
    [∀ x, TopologicalSpace (E x)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle (⊤ : WithTop ℕ∞) F E IB]
    (e e' : Trivialization F (π F E)) [MemTrivializationAtlas e] [MemTrivializationAtlas e'] :
    ContMDiffOn (IB.tangent.prod 𝓘(𝕜, F).tangent) (IB.tangent.prod 𝓘(𝕜, F).tangent) ⊤
      (fun p ↦ Tangent.map
        (e.toOpenPartialHomeomorph.symm ≫ₕ e'.toOpenPartialHomeomorph) p)
      (Tangent.bundle (TotalSpace F E)) := by
  sorry
