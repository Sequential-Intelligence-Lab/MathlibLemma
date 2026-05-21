import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 60. Smoothness of the graph of a section as an embedded submanifold
lemma Bundle.section_isSubmanifold
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B]
    [ChartedSpace HB B] [IsManifold IB n B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)]
    [∀ x, TopologicalSpace (E x)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle (⊤ : WithTop ℕ∞) F E IB]
    (s : ∀ x, E x)
    (hs : ContMDiff IB (IB.prod 𝓘(𝕜, F)) ⊤ (fun x ↦ Bundle.TotalSpace.mk' F x (s x))) :
    IsClosedEmbedding (fun x ↦ Bundle.TotalSpace.mk' F x (s x)) := by
  sorry
