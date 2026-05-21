import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 85. Smoothness of lifting of a vector field from base to total space using zero section
lemma Bundle.contMDiff_lift_vectorField_zeroSection
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B]
    [ChartedSpace HB B] [IsManifold IB n B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (E : B → Type*) [∀ x, TopologicalSpace (E x)]
    [TopologicalSpace (TotalSpace F E)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle (⊤ : WithTop ℕ∞) F E IB]
    (X : Tangent B → Tangent B)
    (hX : ContMDiff IB.tangent IB.tangent ⊤ X) :
    ContMDiff IB.tangent (IB.prod 𝓘(𝕜, F)).tangent ⊤
      (fun v ↦ Tangent.map (Bundle.zeroSection F E) (X v)) := by
  sorry
