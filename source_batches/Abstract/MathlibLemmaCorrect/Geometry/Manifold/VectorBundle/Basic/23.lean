import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 24. Smoothness of transition in product of manifolds for bundles
lemma Bundle.contMDiff_coordChange_prod_base
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [TopologicalSpace B']
    [ChartedSpace HB B] [ChartedSpace HB B']
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle n F E IB]
    (f : B' → B) (hf : ContMDiff IM IB n f)
    (e e' : Trivialization F (π F E)) [MemTrivializationAtlas e] [MemTrivializationAtlas e'] :
    ContMDiffOn IM 𝓘(𝕜, F →L[𝕜] F) n
      (fun b' ↦ (e.coordChangeL 𝕜 e' (f b') : F →L[𝕜] F))
      (f ⁻¹' (e.baseSet ∩ e'.baseSet)) := by
  sorry
