import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 5. Smoothness of bundle projection restricted to a trivialization
lemma Bundle.contMDiffOn_proj_source_trivialization
    [NontriviallyNormedField 𝕜] [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace B] [TopologicalSpace (TotalSpace F E)]
    [∀ x, TopologicalSpace (E x)] [ChartedSpace HB B] [FiberBundle F E]
    (e : Trivialization F (π F E)) [MemTrivializationAtlas e] :
    ContMDiffOn (IB.prod 𝓘(𝕜, F)) IB n (π F E) e.source := by
  sorry
