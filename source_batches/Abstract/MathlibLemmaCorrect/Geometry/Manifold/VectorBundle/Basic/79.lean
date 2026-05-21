import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 80. Pullback of smooth section along smooth base map is smooth
lemma Bundle.contMDiff_pullback_section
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
    (s : ∀ x, E x)
    (hs : ContMDiff IB (IB.prod 𝓘(𝕜, F)) n (fun x ↦ Bundle.TotalSpace.mk' F x (s x))) :
    ContMDiff IM (IM.prod 𝓘(𝕜, F)) n
      (fun x ↦ Bundle.TotalSpace.mk' F (f x) (s (f x))) := by
  sorry
