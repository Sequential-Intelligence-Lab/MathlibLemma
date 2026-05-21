import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 62. Smoothness of local trivialization as a bundle isomorphism
lemma Trivialization.contMDiffOn_asBundleIso
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B]
    [ChartedSpace HB B] [IsManifold IB n B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)]
    [∀ x, TopologicalSpace (E x)] [FiberBundle F E]
    (e : Trivialization F (π F E)) [MemTrivializationAtlas e] :
    ContMDiffOn (IB.prod 𝓘(𝕜, F)) (IB.prod 𝓘(𝕜, F)) n
      e e.source ∧
      ContMDiffOn (IB.prod 𝓘(𝕜, F)) (IB.prod 𝓘(𝕜, F)) n
        e.toOpenPartialHomeomorph.symm e.target := by
  sorry
