import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 69. Regularity of section obtained by integrating a vertical vector field (formal)
lemma Bundle.contMDiff_flow_vertical_vectorField_section
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B]
    [ChartedSpace HB B] [IsManifold IB n B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (E : B → Type*) [∀ x, TopologicalSpace (E x)]
    [TopologicalSpace (TotalSpace F E)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle (⊤ : WithTop ℕ∞) F E IB]
    (X : TotalSpace F E → TotalSpace F E)
    (hX : ContMDiff (IB.prod 𝓘(𝕜, F)) (IB.prod 𝓘(𝕜, F)) ⊤ X)
    (vert : ∀ p, (X p).proj = p.proj) :
    ∃ Φ : ℝ → TotalSpace F E → TotalSpace F E,
      (∀ t, ContMDiff (IB.prod 𝓘(𝕜, F)) (IB.prod 𝓘(𝕜, F)) ⊤ (Φ t)) := by
  sorry
