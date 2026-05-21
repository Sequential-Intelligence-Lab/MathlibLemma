import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 78. Smoothness of parallel transport along a smooth curve (formal)
lemma Bundle.contMDiff_parallelTransport_curve
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B]
    [ChartedSpace HB B] [IsManifold IB (⊤ : WithTop ℕ∞) B]
    [TopologicalSpace M]
    [ChartedSpace HM M] [IsManifold IM (⊤ : WithTop ℕ∞) M]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (E : B → Type*) [∀ x, TopologicalSpace (E x)]
    [TopologicalSpace (TotalSpace F E)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle (⊤ : WithTop ℕ∞) F E IB]
    (∇ : Connection 𝕜 F E)
    (γ : M → B) (hγ : ContMDiff IM IB ⊤ γ) :
    ∃ P : M → (F →L[𝕜] F),
      ContMDiff IM 𝓘(𝕜, F →L[𝕜] F) ⊤ P := by
  sorry
