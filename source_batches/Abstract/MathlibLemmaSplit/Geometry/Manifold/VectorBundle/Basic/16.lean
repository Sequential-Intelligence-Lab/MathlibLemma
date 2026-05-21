import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 17. Smoothness of fiberwise linear maps seen as maps between total spaces
lemma Bundle.contMDiff_fiberwiseLinear_toTotalSpace
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup EM] [NormedSpace 𝕜 EM]
    (F' : Type*) [NormedAddCommGroup F'] [NormedSpace 𝕜 F']
    (E' : B → Type*)
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)]
    [TopologicalSpace (TotalSpace F' E')] [∀ x, TopologicalSpace (E' x)]
    [FiberBundle F E] [FiberBundle F' E']
    [VectorBundle 𝕜 F E] [VectorBundle 𝕜 F' E']
    [ContMDiffVectorBundle n F E IB] [ContMDiffVectorBundle n F' E' IB]
    (L : ∀ x, E x →ₗ[𝕜] E' x)
    (hL : ∀ x, IsLinearMap 𝕜 (L x)) :
    ContMDiff (IB.prod 𝓘(𝕜, F)) (IB.prod 𝓘(𝕜, F')) n
      (fun p : TotalSpace F E ↦ ⟨p.proj, L p.proj p.2⟩) := by
  sorry
