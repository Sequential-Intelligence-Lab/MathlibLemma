import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 33. VectorPrebundle coordinate changes depend smoothly on base in charted space sense
lemma VectorPrebundle.isContMDiff_coordChange_comp_chart
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B] [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)]
    (a : VectorPrebundle 𝕜 F E) [a.IsContMDiff IB n]
    {e e' : Pretrivialization F (π F E)}
    (he : e ∈ a.pretrivializationAtlas) (he' : e' ∈ a.pretrivializationAtlas)
    (x₀ : B) :
    ContMDiffAt IB 𝓘(𝕜, F →L[𝕜] F) n
      (fun b ↦ a.contMDiffCoordChange n IB he he' b) x₀ := by
  sorry
