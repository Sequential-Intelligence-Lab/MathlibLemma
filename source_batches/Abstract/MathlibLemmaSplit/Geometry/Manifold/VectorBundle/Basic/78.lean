import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 79. Smoothness of vector bundle pullback along immersion
lemma Bundle.contMDiffVectorBundle_pullback_immersion
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [TopologicalSpace M]
    [ChartedSpace HB B] [ChartedSpace HM M]
    [IsManifold IB n B] [IsManifold IM n M]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (E : B → Type*) [∀ x, TopologicalSpace (E x)]
    [TopologicalSpace (TotalSpace F E)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle n F E IB]
    (f : M → B) (hf : ContMDiff IM IB n f)
    (himm : Immersion IM IB f) :
    ContMDiffVectorBundle n F (fun x : M ↦ E (f x)) IM := by
  sorry
