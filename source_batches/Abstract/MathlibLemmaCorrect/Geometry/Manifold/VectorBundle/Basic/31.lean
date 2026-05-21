import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 32. VectorBundleCore transition is C^n in each variable separately in coordinates
lemma VectorBundleCore.contMDiff_coordChange_fiber'
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {ι : Type*} (Z : VectorBundleCore 𝕜 B F ι)
    [Z.IsContMDiff IB n]
    (i j : ι) :
    ContMDiffOn (IB.prod 𝓘(𝕜, F)) 𝓘(𝕜, F) n
      (fun p : B × F ↦ (Z.coordChange i j p.1) p.2)
      ((Z.baseSet i ∩ Z.baseSet j) ×ˢ (Set.univ : Set F)) := by
  sorry
