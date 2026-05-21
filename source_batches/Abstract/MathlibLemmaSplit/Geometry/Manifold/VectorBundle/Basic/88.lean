import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 89. Smoothness of coordinate change in a neighborhood of base point
lemma Trivialization.contMDiffOn_coordChange_neighborhood
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B]
    [IsManifold IB n B] [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle n F E IB]
    (e e' : Trivialization F (π F E)) [MemTrivializationAtlas e] [MemTrivializationAtlas e']
    {x₀ : B} (hx₀ : x₀ ∈ e.baseSet ∩ e'.baseSet) :
    ∃ U : Set B, IsOpen U ∧ x₀ ∈ U ∧
      ContMDiffOn IB 𝓘(𝕜, F →L[𝕜] F) n
        (fun x ↦ e.coordChangeL 𝕜 e' x) U := by
  sorry
