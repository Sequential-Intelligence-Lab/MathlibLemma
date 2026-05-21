import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 44. Relation between `contMDiffWithinAt` for bundle chart and base chart
lemma FiberBundle.contMDiffWithinAt_extChartAt_iff
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B] [IsManifold IB n B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)]
    [FiberBundle F E]
    [TopologicalSpace M] [ChartedSpace HM M]
    {f : M → TotalSpace F E} {s : Set M} {x₀ : M}
    (hx : f x₀ ∈ (extChartAt (IB.prod 𝓘(𝕜, F)) (f x₀)).source) :
    ContMDiffWithinAt IM (IB.prod 𝓘(𝕜, F)) n f s x₀ ↔
    ContMDiffWithinAt IM (IB.prod 𝓘(𝕜, F)) n
      (fun y ↦ extChartAt (IB.prod 𝓘(𝕜, F)) (f x₀) (f y)) s x₀ := by
  sorry
