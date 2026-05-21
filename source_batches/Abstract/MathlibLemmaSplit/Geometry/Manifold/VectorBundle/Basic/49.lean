import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 50. Smoothness of inner product on fibers in a Hermitian vector bundle
lemma Bundle.contMDiff_fiber_inner
    [IsROrC 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B]
    [InnerProductSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle (⊤ : WithTop ℕ∞) F E IB] :
    ContMDiff ((IB.prod 𝓘(𝕜, F)).prod (IB.prod 𝓘(𝕜, F))) 𝓘(𝕜, 𝕜) ⊤
      (fun p : TotalSpace F E × TotalSpace F E ↦
        if h : p.1.proj = p.2.proj then
          ⟪p.1.2, (cast (by simpa using congrArg _ h) p.2.2)⟫_𝕜
        else 0) := by
  sorry
