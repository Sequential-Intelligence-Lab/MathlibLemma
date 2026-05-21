import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 39. Smoothness of local trivialization projections in bundle total space manifold
lemma FiberBundle.contMDiff_chartAt_proj
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B] [IsManifold IB n B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)] [FiberBundle F E]
    [VectorBundle 𝕜 F E] [ContMDiffVectorBundle n F E IB]
    (x : TotalSpace F E) :
    ContMDiffAt (IB.prod 𝓘(𝕜, F)) IB n
      (fun y ↦ (FiberBundle.chartedSpace_chartAt (F := F) (E := E) y).toPartialEquiv y |>.1) x := by
  sorry
