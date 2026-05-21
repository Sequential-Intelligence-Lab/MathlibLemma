import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 86. Smoothness of induced map on fibers from smooth map of scalars
lemma Bundle.contMDiff_scalar_change
    [NontriviallyNormedField 𝕜]
    [NontriviallyNormedField 𝕜']
    [TopologicalSpace B]
    [ChartedSpace HB B] [IsManifold IB n B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F] [NormedSpace 𝕜' F]
    (E : B → Type*) [∀ x, TopologicalSpace (E x)]
    [TopologicalSpace (TotalSpace F E)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle n F E IB]
    (φ : 𝕜 → 𝕜') (hφ : ContDiff 𝕜 n φ) :
    ContMDiff (IB.prod 𝓘(𝕜, F)) (IB.prod 𝓘(𝕜', F)) n
      (fun p : TotalSpace F E ↦ ⟨p.proj, p.2⟩) := by
  sorry
