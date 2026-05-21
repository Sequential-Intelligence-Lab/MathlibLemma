import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 16. Smoothness of fiberwise addition interpreted on total space
lemma Bundle.contMDiffOn_add_totalSpace
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle n F E IB] :
    ContMDiffOn ((IB.prod 𝓘(𝕜, F)).prod (IB.prod 𝓘(𝕜, F)))
      (IB.prod 𝓘(𝕜, F)) n
      (fun p : (TotalSpace F E × TotalSpace F E) ↦
        if h : p.1.proj = p.2.proj then
          Bundle.TotalSpace.mk' F p.1.proj
            ((Classical.choice (Classical.decEq _))) else p.1)
      (Set.univ) := by
  sorry
