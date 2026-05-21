import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 93. Smoothness of transition maps between bundle charts in `FiberBundle.chartedSpace`
lemma FiberBundle.contMDiff_chartedSpace_trans
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace HB] [TopologicalSpace B]
    [ChartedSpace HB B] [IsManifold IB n B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)]
    [∀ x, TopologicalSpace (E x)] [FiberBundle F E]
    [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle n F E IB]
    (x y : TotalSpace F E) :
    ContMDiffOn (IB.prod 𝓘(𝕜, F)) (IB.prod 𝓘(𝕜, F)) n
      (fun p ↦
        (chartAt (ModelProd HB F) x) (chartAt (ModelProd HB F) y).symm p)
      ((chartAt (ModelProd HB F) y).target ∩
        (chartAt (ModelProd HB F) x).source) := by
  sorry
