import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 38. Smoothness of induced linear isometry on each fiber from a smooth diffeo of base
lemma Bundle.contMDiff_fiberIso_of_base_diffeomorph
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [TopologicalSpace B']
    [ChartedSpace HB B] [ChartedSpace HB B']
    [IsManifold IB n B] [IsManifold IB n B']
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (E : B → Type*) [∀ x, TopologicalSpace (E x)]
    (E' : B' → Type*) [∀ x, TopologicalSpace (E' x)]
    [TopologicalSpace (TotalSpace F E)] [TopologicalSpace (TotalSpace F E')]
    [FiberBundle F E] [FiberBundle F E']
    [VectorBundle 𝕜 F E] [VectorBundle 𝕜 F E']
    [ContMDiffVectorBundle n F E IB] [ContMDiffVectorBundle n F E' IB]
    (f : B ≃ᵐ[𝕜] B') (φ : ∀ x, E x ≃L[𝕜] E' (f x)) :
    ContMDiff (IB.prod 𝓘(𝕜, F)) (IB.prod 𝓘(𝕜, F)) n
      (fun p : TotalSpace F E ↦ ⟨f p.proj, φ p.proj p.2⟩) := by
  sorry
