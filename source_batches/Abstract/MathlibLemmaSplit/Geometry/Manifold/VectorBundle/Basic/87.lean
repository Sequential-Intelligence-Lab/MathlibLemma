import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 88. Smoothness of evaluation of coordinate change at a fixed vector
lemma Trivialization.contMDiffAt_coordChange_fixed_vector
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B]
    [IsManifold IB n B] [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle n F E IB]
    (e e' : Trivialization F (π F E)) [MemTrivializationAtlas e] [MemTrivializationAtlas e']
    (v : F) {x₀ : B} (hx₀ : x₀ ∈ e.baseSet ∩ e'.baseSet) :
    ContMDiffAt IB 𝓘(𝕜, F) n
      (fun x ↦ e.coordChange e' x v) x₀ := by
  sorry
