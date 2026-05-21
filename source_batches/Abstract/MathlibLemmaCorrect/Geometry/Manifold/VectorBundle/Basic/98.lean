import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 99. Smoothness of fiberwise evaluation of a smooth family of linear maps on a section
lemma Bundle.contMDiff_eval_linear_family_on_section
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B]
    [ChartedSpace HB B] [IsManifold IB n B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (E : B → Type*) [∀ x, TopologicalSpace (E x)]
    [TopologicalSpace (TotalSpace F E)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle n F E IB]
    (L : B → F →L[𝕜] F) (hL : ContMDiff IB 𝓘(𝕜, F →L[𝕜] F) n L)
    (s : ∀ x, E x)
    (hs : ContMDiff IB (IB.prod 𝓘(𝕜, F)) n (fun x ↦ Bundle.TotalSpace.mk' F x (s x))) :
    ContMDiff IB (IB.prod 𝓘(𝕜, F)) n
      (fun x ↦ Bundle.TotalSpace.mk' F x (L x (s x))) := by
  sorry
