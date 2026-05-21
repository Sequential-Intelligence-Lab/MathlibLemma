import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 2. Version of `contMDiff_totalSpace` on a neighborhood
lemma Bundle.contMDiffOn_totalSpace_of_local
    [NontriviallyNormedField 𝕜] [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)]
    [TopologicalSpace HB] [TopologicalSpace B] [ChartedSpace HB B]
    [FiberBundle F E] [TopologicalSpace M] [ChartedSpace HM M]
    {s : Set M} {f : M → TotalSpace F E}
    (hproj : ContMDiffOn IM IB n (fun x ↦ (f x).proj) s)
    (hcomp : ∀ x ∈ s,
      ContMDiffWithinAt IM 𝓘(𝕜, F) n
        (fun y ↦ (trivializationAt F E (f x).proj (f y)).2) s x) :
    ContMDiffOn IM (IB.prod 𝓘(𝕜, F)) n f s := by
  sorry
