import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 41. Smoothness of local trivialization composed with extChartAt
lemma FiberBundle.contMDiff_extChartAt_trivialization
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B] [IsManifold IB n B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)] [FiberBundle F E]
    {EB : Type*} [NormedAddCommGroup EB] [NormedSpace 𝕜 EB]
    (x : TotalSpace F E) :
    ContMDiffWithinAt (IB.prod 𝓘(𝕜, F)) (IB.prod 𝓘(𝕜, F)) n
      (fun y ↦ extChartAt (IB.prod 𝓘(𝕜, F)) x (trivializationAt F E x.proj y))
      (Set.univ) x := by
  sorry
