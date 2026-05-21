import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 83. Smoothness of the identity section in the trivial line bundle
lemma Bundle.contMDiff_identity_section_trivial
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B]
    [ChartedSpace HB B] [IsManifold IB n B]
    (Etriv : B → Type*) [∀ x, TopologicalSpace (Etriv x)]
    [NormedAddCommGroup 𝕜] [NormedSpace 𝕜 𝕜]
    [TopologicalSpace (TotalSpace 𝕜 Etriv)]
    [FiberBundle 𝕜 Etriv] [VectorBundle 𝕜 𝕜 Etriv]
    [ContMDiffVectorBundle n 𝕜 Etriv IB]
    (s : ∀ x, Etriv x)
    (hs : ∀ x, s x = (1 : 𝕜)) :
    ContMDiff IB (IB.prod 𝓘(𝕜, 𝕜)) n (fun x ↦ Bundle.TotalSpace.mk' 𝕜 x (s x)) := by
  sorry
